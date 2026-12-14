import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_app/features/pokemon_detail/pokemon_detail.dart';
import 'package:pokedex_app/features/pokemon_detail/view/widgets/cry_button.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import '../../../../helpers/helpers.dart';

void main() {
  const url = 'https://cries.test/25.ogg';

  late MockPokedexAudioCubit audio;

  Future<void> pumpButton(WidgetTester tester, PokedexAudioState state) {
    whenListen(
      audio,
      const Stream<PokedexAudioState>.empty(),
      initialState: state,
    );
    return tester.pumpApp(
      BlocProvider<PokedexAudioCubit>.value(
        value: audio,
        child: const Scaffold(
          body: CryButton(url: url, color: Colors.white),
        ),
      ),
    );
  }

  setUp(() {
    audio = MockPokedexAudioCubit();
    when(() => audio.playCry(url)).thenAnswer((_) async {});
    when(audio.stop).thenAnswer((_) async {});
  });

  group('CryButton', () {
    testWidgets('plays the cry', (tester) async {
      // Arrange
      await pumpButton(tester, const PokedexAudioState());

      // Act
      await tester.tap(find.byTooltip('Play cry'));

      // Assert
      verify(() => audio.playCry(url)).called(1);
    });

    testWidgets('stops the cry while it plays', (tester) async {
      // Arrange
      await pumpButton(tester, const PokedexAudioState(playing: .cry));

      // Act
      await tester.tap(find.byTooltip('Stop cry'));

      // Assert
      verify(audio.stop).called(1);
      verifyNever(() => audio.playCry(any()));
    });

    testWidgets('plays the cry over the voice', (tester) async {
      // Arrange
      await pumpButton(tester, const PokedexAudioState(playing: .voice));

      // Act
      await tester.tap(find.byTooltip('Play cry'));

      // Assert
      verify(() => audio.playCry(url)).called(1);
    });
  });
}
