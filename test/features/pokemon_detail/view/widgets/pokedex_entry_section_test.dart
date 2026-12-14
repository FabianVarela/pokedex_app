import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_app/features/pokemon_detail/pokemon_detail.dart';
import 'package:pokedex_app/features/pokemon_detail/view/widgets/pokedex_entry_section.dart';
import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import '../../../../helpers/helpers.dart';

void main() {
  const description = 'Guarda electricidad en sus mejillas.';

  late MockPokedexAudioCubit audio;

  Future<void> pumpSection(
    WidgetTester tester, {
    PokedexAudioState state = const PokedexAudioState(),
    PokedexEntry? pokedexEntry,
  }) {
    whenListen(
      audio,
      const Stream<PokedexAudioState>.empty(),
      initialState: state,
    );
    return tester.pumpApp(
      BlocProvider<PokedexAudioCubit>.value(
        value: audio,
        child: Scaffold(
          body: PokedexEntrySection(
            entry: pokedexEntry ?? entry(),
            description: description,
          ),
        ),
      ),
    );
  }

  setUp(() {
    audio = MockPokedexAudioCubit();
    when(() => audio.speak(any(), languageCode: any(named: 'languageCode')))
        .thenAnswer((_) async {});
    when(audio.stop).thenAnswer((_) async {});
  });

  group('PokedexEntrySection', () {
    testWidgets('shows the category and the entry', (tester) async {
      // Act
      await pumpSection(tester);

      // Assert
      expect(find.text('Pokémon Ratón'), findsOneWidget);
      expect(find.text(description), findsOneWidget);
    });

    testWidgets('reads the name, the category and the entry aloud', (
      tester,
    ) async {
      // Arrange
      await pumpSection(tester);

      // Act
      await tester.tap(find.text('Listen'));

      // Assert
      verify(
        () => audio.speak(
          'Pikachu. Pokémon Ratón. $description',
          languageCode: 'es',
        ),
      ).called(1);
    });

    testWidgets('reads the name and the entry without a category', (
      tester,
    ) async {
      // Arrange
      await pumpSection(tester, pokedexEntry: entry(genus: null));

      // Act
      await tester.tap(find.text('Listen'));

      // Assert
      expect(find.text('Pokémon Ratón'), findsNothing);
      verify(() => audio.speak('Pikachu. $description', languageCode: 'es'))
          .called(1);
    });

    testWidgets('stops reading while it speaks', (tester) async {
      // Arrange
      await pumpSection(
        tester,
        state: const PokedexAudioState(playing: .voice),
      );

      // Act
      await tester.tap(find.text('Stop'));

      // Assert
      verify(audio.stop).called(1);
      verifyNever(
        () => audio.speak(any(), languageCode: any(named: 'languageCode')),
      );
    });
  });
}
