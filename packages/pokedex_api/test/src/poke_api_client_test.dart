import 'package:dio/dio.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_api/pokedex_api.dart';
import 'package:test/test.dart';

import '../helpers/fixtures.dart';
import '../helpers/mock_adapter.dart';

void main() {
  /// The request [adapter] received, which must be the only one.
  RequestOptions sentRequest(MockHttpClientAdapter adapter) {
    return verify(() => adapter.fetch(captureAny(), any(), any()))
            .captured
            .single
        as RequestOptions;
  }

  group('PokeApiClient', () {
    late MockHttpClientAdapter adapter;
    late PokeApiClient client;

    setUpAll(() => registerFallbackValue(RequestOptions()));

    setUp(() {
      adapter = MockHttpClientAdapter();
      client = PokeApiClient(
        dio: Dio(BaseOptions(baseUrl: PokeApiClient.baseUrl))
          ..httpClientAdapter = adapter,
      );
    });

    group('create', () {
      test('configures the base URL and timeouts', () {
        final options = PokeApiClient.create().dio.options;

        expect(options.baseUrl, PokeApiClient.baseUrl);
        expect(options.connectTimeout, const Duration(seconds: 10));
        expect(options.receiveTimeout, const Duration(seconds: 15));
      });

      test('adds the given interceptors after the retries', () {
        final logger = LogInterceptor();

        final interceptors = PokeApiClient.create(interceptors: [logger])
            .dio
            .interceptors;

        expect(interceptors.whereType<RetryInterceptor>(), hasLength(1));
        expect(interceptors.last, logger);
      });
    });

    group('getPokemonList', () {
      test('requests the page and parses it', () async {
        when(anyFetch(adapter))
            .thenAnswer((_) async => jsonBody(Fixtures.pokemonList()));

        final response = await client.getPokemonList(offset: 20, limit: 10);

        expect(
          response.results.first,
          const NamedResource(id: 1, name: 'bulbasaur'),
        );

        final request = sentRequest(adapter);
        expect(request.method, 'GET');
        expect(
          request.uri.toString(),
          '${PokeApiClient.baseUrl}pokemon?offset=20&limit=10',
        );
      });
    });

    group('getPokemonDetail', () {
      test('requests the pokemon by id and parses it', () async {
        when(anyFetch(adapter))
            .thenAnswer((_) async => jsonBody(Fixtures.pokemonDetail()));

        final response = await client.getPokemonDetail(25);

        expect(response.name, 'pikachu');
        expect(
          sentRequest(adapter).uri.toString(),
          '${PokeApiClient.baseUrl}pokemon/25/',
        );
      });

      test('throws a not found exception for a 404', () async {
        when(anyFetch(adapter))
            .thenAnswer((_) async => jsonBody('Not Found', statusCode: 404));

        await expectLater(
          client.getPokemonDetail(999999),
          throwsA(isA<PokeApiNotFoundException>()),
        );
      });

      test('throws a network exception when offline', () async {
        when(anyFetch(adapter)).thenThrow(
          DioException.connectionError(
            requestOptions: RequestOptions(),
            reason: 'offline',
          ),
        );

        await expectLater(
          client.getPokemonDetail(25),
          throwsA(isA<PokeApiNetworkException>()),
        );
      });

      test('throws a format exception for an unexpected body', () async {
        when(anyFetch(adapter))
            .thenAnswer((_) async => jsonBody({'id': 'twenty-five'}));

        await expectLater(
          client.getPokemonDetail(25),
          throwsA(isA<PokeApiFormatException>()),
        );
      });
    });
  });
}
