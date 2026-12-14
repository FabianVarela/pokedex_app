import 'package:dio/dio.dart';
import 'package:pokedex_api/src/exceptions/dio_exception_mapper.dart';
import 'package:pokedex_api/src/exceptions/poke_api_exception.dart';
import 'package:pokedex_api/src/interceptors/retry_interceptor.dart';
import 'package:pokedex_api/src/models/ability_response.dart';
import 'package:pokedex_api/src/models/pokemon_detail_response.dart';
import 'package:pokedex_api/src/models/pokemon_list_response.dart';
import 'package:pokedex_api/src/models/pokemon_species_response.dart';

/// A client for the endpoints of the PokéAPI the app uses.
///
/// Every method throws a [PokeApiException] when it fails, and nothing else.
class PokeApiClient {
  /// Uses [dio] as it is: tests pass one with a fake adapter.
  new({required this._dio});

  /// Configures a [Dio] for the PokéAPI, which retries failed requests, and
  /// adds [interceptors] after the retries, such as a logger.
  ///
  /// It sends no custom headers: on the web they would add a CORS preflight
  /// request to each call.
  factory create({List<Interceptor> interceptors = const []}) {
    final dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 15),
      ),
    );
    dio.interceptors.addAll([RetryInterceptor(dio: dio), ...interceptors]);
    return PokeApiClient(dio: dio);
  }

  /// The root of the API.
  static const baseUrl = 'https://pokeapi.co/api/v2/';

  final Dio _dio;

  /// The underlying [Dio], to inspect its configuration.
  Dio get dio => _dio;

  /// Gets [limit] Pokémon, skipping the first [offset].
  Future<PokemonListResponse> getPokemonList({
    required int offset,
    required int limit,
  }) => _get(
    'pokemon',
    PokemonListResponse.fromJson,
    queryParameters: {'offset': offset, 'limit': limit},
  );

  /// Gets the detail of the Pokémon with the given [id].
  Future<PokemonDetailResponse> getPokemonDetail(int id) =>
      _get('pokemon/$id/', PokemonDetailResponse.fromJson);

  /// Gets the species with the given [id], which has the Pokédex entry.
  Future<PokemonSpeciesResponse> getPokemonSpecies(int id) =>
      _get('pokemon-species/$id/', PokemonSpeciesResponse.fromJson);

  /// Gets the ability with the given [name], such as `static`.
  Future<AbilityResponse> getAbility(String name) =>
      _get('ability/$name/', AbilityResponse.fromJson);

  Future<T> _get<T>(
    String path,
    T Function(Object? json) parse, {
    Map<String, Object?>? queryParameters,
  }) async {
    final Response<Object?> response;
    try {
      response = await _dio.get<Object?>(
        path,
        queryParameters: queryParameters,
      );
    } on DioException catch (error) {
      throw error.toPokeApiException();
    }

    try {
      return parse(response.data);
    } on FormatException {
      throw const PokeApiFormatException();
    }
  }
}
