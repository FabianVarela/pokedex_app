import 'package:mocktail/mocktail.dart';
import 'package:pokedex_domain/pokedex_domain.dart';

class MockPokemonRepository extends Mock implements PokemonRepository;

class MockFavoritesRepository extends Mock implements FavoritesRepository;
