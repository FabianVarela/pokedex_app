import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:integration_test/integration_test.dart';
import 'package:pokedex_app/app/app.dart';
import 'package:pokedex_app/features/favorites/favorites.dart';
import 'package:pokedex_app/features/pokemon_detail/pokemon_detail.dart';
import 'package:pokedex_app/features/pokemon_detail/view/widgets/cry_button.dart';
import 'package:pokedex_app/features/pokemon_detail/view/widgets/favorite_button.dart';
import 'package:pokedex_app/features/pokemon_detail/view/widgets/pokedex_entry_section.dart';
import 'package:pokedex_app/features/pokemon_list/pokemon_list.dart';
import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

/// End-to-end flows on the real app: the PokéAPI, the Drift database, the
/// image cache and the audio, on a device, a simulator or a browser.
///
/// Widgets are found by type and icon, not by text, so the flows pass in
/// any language the device uses.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  Future<void> pumpUntil(
    WidgetTester tester,
    bool Function() condition, {
    required String reason,
    Duration timeout = const Duration(seconds: 30),
  }) async {
    final end = DateTime.now().add(timeout);
    while (!condition()) {
      if (DateTime.now().isAfter(end)) {
        throw TestFailure('Timed out waiting until $reason');
      }
      await tester.pump(const Duration(milliseconds: 200));
    }
  }

  Future<void> pumpUntilFound(WidgetTester tester, Finder finder) {
    return pumpUntil(
      tester,
      () => finder.evaluate().isNotEmpty,
      reason: '$finder is shown',
    );
  }

  Future<void> pumpUntilGone(WidgetTester tester, Finder finder) {
    return pumpUntil(
      tester,
      () => finder.evaluate().isEmpty,
      reason: '$finder is gone',
    );
  }

  Future<void> clearFavorites(WidgetTester tester) async {
    final repository = tester
        .element(find.byType(PokemonListView))
        .read<FavoritesRepository>();
    final favorites = await repository.watchFavorites().first;
    for (final pokemon in favorites.fold((_) => <PokemonSummary>[], (f) => f)) {
      await repository.setFavorite(pokemon, isFavorite: false);
    }
  }

  Future<void> startApp(WidgetTester tester) async {
    final directory = await Directory.systemTemp.createTemp('pokedex_e2e');
    HydratedBloc.storage = await HydratedStorage.build(
      storageDirectory: HydratedStorageDirectory(directory.path),
    );
    await tester.pumpWidget(const App());
    await pumpUntilFound(tester, find.byType(PokemonCard));
    await clearFavorites(tester);
  }

  Future<void> openPikachu(WidgetTester tester) async {
    await tester.enterText(find.byType(TextField), 'pika');
    await pumpUntilFound(tester, find.text('Pikachu'));
    await tester.tap(find.byType(PokemonCard).first);
    await pumpUntilFound(tester, find.byType(PokemonDetailView));
    await pumpUntilFound(tester, find.byType(FavoriteButton).hitTestable());
    await pumpUntilFound(tester, find.byType(PokedexEntrySection));
  }

  Finder tab(IconData icon) {
    return find.descendant(
      of: find.byType(NavigationBar),
      matching: find.byIcon(icon),
    );
  }

  group('Pokédex', () {
    testWidgets('loads the list and opens a Pokémon found by search', (
      tester,
    ) async {
      // Arrange
      await startApp(tester);

      // Act
      await openPikachu(tester);

      // Assert
      final detail = find.byType(PokemonDetailView);
      expect(
        find.descendant(of: detail, matching: find.text('Pikachu')),
        findsOneWidget,
      );
      expect(
        find.descendant(of: detail, matching: find.text('#025')),
        findsOneWidget,
      );
    });

    testWidgets('keeps a favorite in its tab until it is removed', (
      tester,
    ) async {
      // Arrange
      final favoriteCards = find.descendant(
        of: find.byType(FavoritesView),
        matching: find.byType(PokemonCard),
      );
      await startApp(tester);
      await openPikachu(tester);

      // Act
      await tester.tap(find.byType(FavoriteButton));
      await tester.pump();
      await tester.tap(tab(Icons.favorite_border));
      await pumpUntilFound(tester, favoriteCards);

      // Assert
      expect(favoriteCards, findsOneWidget);
      expect(
        find.descendant(of: favoriteCards, matching: find.text('Pikachu')),
        findsOneWidget,
      );

      // Act
      await tester.tap(favoriteCards);
      await pumpUntilFound(tester, find.byType(FavoriteButton).hitTestable());
      await tester.tap(find.byType(FavoriteButton).hitTestable());
      await tester.pump();
      await tester.pageBack();
      await pumpUntilGone(tester, favoriteCards);

      // Assert
      expect(favoriteCards, findsNothing);
    });

    testWidgets('shows the Pokédex entry, plays the cry and reads it aloud', (
      tester,
    ) async {
      // Arrange
      final listenButton = find.byIcon(Icons.record_voice_over);
      await startApp(tester);
      await openPikachu(tester);
      final audio = tester
          .element(find.byType(PokemonDetailView))
          .read<PokedexAudioCubit>();

      // Act
      await tester.tap(find.byType(CryButton));
      await pumpUntil(
        tester,
        () => audio.state.playing == null,
        reason: 'the cry ends',
      );

      // Assert
      expect(audio.state.failure, isNull);

      // Act
      await tester.ensureVisible(listenButton);
      await tester.tap(listenButton);
      await pumpUntil(
        tester,
        () => audio.state.playing == null,
        reason: 'the entry is read',
      );

      // Assert
      expect(audio.state.failure, isNull);
    });
  });
}
