import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_app/features/pokemon_detail/pokemon_detail.dart';
import 'package:pokedex_app/features/pokemon_detail/view/widgets/pokedex_entry_section.dart';
import 'package:pokedex_app/features/pokemon_detail/view/widgets/pokemon_info_card.dart';
import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import '../../../../helpers/helpers.dart';

void main() {
  final charizard = PokemonDetail(
    summary: summary(6, name: 'charizard'),
    artworkUrl: null,
    heightInMeters: 1.7,
    weightInKilograms: 90.5,
    baseExperience: 267,
    types: const [.fire, .flying],
    stats: const [
      PokemonStat(kind: .hp, value: 78),
      PokemonStat(kind: .speed, value: 100),
    ],
    abilities: const [
      PokemonAbility(name: 'blaze', isHidden: false),
      PokemonAbility(name: 'solar-power', isHidden: true),
    ],
  );

  Future<void> pumpCard(WidgetTester tester, PokedexEntry pokedexEntry) {
    final audio = MockPokedexAudioCubit();
    whenListen(
      audio,
      const Stream<PokedexAudioState>.empty(),
      initialState: const PokedexAudioState(),
    );
    return tester.pumpApp(
      BlocProvider<PokedexAudioCubit>.value(
        value: audio,
        child: SingleChildScrollView(
          child: PokemonInfoCard(detail: detail(25), entry: pokedexEntry),
        ),
      ),
    );
  }

  group('PokemonInfoCard', () {
    testWidgets('shows the entry and the abilities in its language', (
      tester,
    ) async {
      // Act
      await pumpCard(tester, entry());

      // Assert
      expect(find.text('Pokédex entry'), findsOneWidget);
      expect(find.byType(PokedexEntrySection), findsOneWidget);
      expect(find.text('Elec. Estática'), findsOneWidget);
    });

    testWidgets('hides the entry when it has no description', (tester) async {
      // Act
      await pumpCard(tester, entry(description: null));

      // Assert
      expect(find.text('Pokédex entry'), findsNothing);
      expect(find.byType(PokedexEntrySection), findsNothing);
    });

    testWidgets('names the types', (tester) async {
      // Act
      await tester.pumpApp(
        SingleChildScrollView(child: PokemonInfoCard(detail: charizard)),
      );

      // Assert
      expect(find.byType(TypeChip), findsNWidgets(2));
      expect(find.text('Fire'), findsOneWidget);
      expect(find.text('Flying'), findsOneWidget);
    });

    testWidgets('shows the physical data and the abilities', (tester) async {
      // Act
      await tester.pumpApp(
        SingleChildScrollView(child: PokemonInfoCard(detail: charizard)),
      );

      // Assert
      expect(find.text('90.5 kg'), findsOneWidget);
      expect(find.text('1.7 m'), findsOneWidget);
      expect(find.text('Blaze'), findsOneWidget);
      expect(find.text('Solar Power (hidden)'), findsOneWidget);
    });

    testWidgets('shows a bar for each base stat', (tester) async {
      // Act
      await tester.pumpApp(
        SingleChildScrollView(child: PokemonInfoCard(detail: charizard)),
      );

      // Assert
      expect(find.byType(StatBar), findsNWidgets(2));
      expect(find.text('HP'), findsOneWidget);
      expect(find.text('SPD'), findsOneWidget);
    });

    testWidgets('accents the titles with a dark type color', (tester) async {
      // Arrange
      final poison = PokemonDetail(
        summary: summary(23),
        artworkUrl: null,
        heightInMeters: 2,
        weightInKilograms: 6.9,
        baseExperience: 58,
        types: const [.poison],
        stats: const [],
        abilities: const [],
      );

      // Act
      await tester.pumpApp(
        SingleChildScrollView(child: PokemonInfoCard(detail: poison)),
      );

      // Assert
      final context = tester.element(find.byType(PokemonInfoCard));
      final title = tester.widget<Text>(find.text('About'));
      expect(title.style?.color, context.typeColors.of('poison'));
    });
  });
}
