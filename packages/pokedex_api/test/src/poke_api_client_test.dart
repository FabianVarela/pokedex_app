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
        // Act
        final options = PokeApiClient.create().dio.options;

        // Assert
        expect(options.baseUrl, PokeApiClient.baseUrl);
        expect(options.connectTimeout, const Duration(seconds: 10));
        expect(options.receiveTimeout, const Duration(seconds: 15));
      });

      test('adds the given interceptors after the retries', () {
        // Arrange
        final logger = LogInterceptor();

        // Act
        final interceptors = PokeApiClient.create(interceptors: [logger])
            .dio
            .interceptors;

        // Assert
        expect(interceptors.whereType<RetryInterceptor>(), hasLength(1));
        expect(interceptors.last, logger);
      });
    });

    group('getPokemonList', () {
      test('requests the page and parses it', () async {
        // Arrange
        when(anyFetch(adapter))
            .thenAnswer((_) async => jsonBody(Fixtures.pokemonList()));

        // Act
        final response = await client.getPokemonList(offset: 20, limit: 10);

        // Assert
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
        // Arrange
        when(anyFetch(adapter))
            .thenAnswer((_) async => jsonBody(Fixtures.pokemonDetail()));

        // Act
        final response = await client.getPokemonDetail(25);

        // Assert
        expect(response.name, 'pikachu');
        expect(
          sentRequest(adapter).uri.toString(),
          '${PokeApiClient.baseUrl}pokemon/25/',
        );
      });

      test('throws a not found exception for a 404', () async {
        // Arrange
        when(anyFetch(adapter))
            .thenAnswer((_) async => jsonBody('Not Found', statusCode: 404));

        // Act & Assert
        await expectLater(
          client.getPokemonDetail(999999),
          throwsA(isA<PokeApiNotFoundException>()),
        );
      });

      test('throws a network exception when offline', () async {
        // Arrange
        when(anyFetch(adapter)).thenThrow(
          DioException.connectionError(
            requestOptions: RequestOptions(),
            reason: 'offline',
          ),
        );

        // Act & Assert
        await expectLater(
          client.getPokemonDetail(25),
          throwsA(isA<PokeApiNetworkException>()),
        );
      });

      test('throws a format exception for an unexpected body', () async {
        // Arrange
        when(anyFetch(adapter))
            .thenAnswer((_) async => jsonBody({'id': 'twenty-five'}));

        // Act & Assert
        await expectLater(
          client.getPokemonDetail(25),
          throwsA(isA<PokeApiFormatException>()),
        );
      });
    });

    group('getPokemonSpecies', () {
      test('requests the species by id and parses it', () async {
        // Arrange
        when(anyFetch(adapter))
            .thenAnswer((_) async => jsonBody(Fixtures.pokemonSpecies()));

        // Act
        final response = await client.getPokemonSpecies(25);

        // Assert
        expect(response.genera['es'], 'Pokémon Ratón');
        expect(
          sentRequest(adapter).uri.toString(),
          '${PokeApiClient.baseUrl}pokemon-species/25/',
        );
      });
    });

    group('getAbility', () {
      test('requests the ability by name and parses it', () async {
        // Arrange
        when(anyFetch(adapter))
            .thenAnswer((_) async => jsonBody(Fixtures.ability()));

        // Act
        final response = await client.getAbility('static');

        // Assert
        expect(response.names['es'], 'Electricidad Estática');
        expect(
          sentRequest(adapter).uri.toString(),
          '${PokeApiClient.baseUrl}ability/static/',
        );
      });
    });
  });
}
