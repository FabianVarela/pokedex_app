import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokedex_app/features/pokemon_detail/cubit/pokedex_audio/pokedex_audio_cubit.dart';
import 'package:pokedex_app/l10n/l10n.dart';
import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

/// The category and the entry of the Pokédex, with a button that reads them
/// aloud, as the Pokédex does: the name, the category and then the entry.
class PokedexEntrySection extends StatelessWidget {
  const new({required this.entry, required this.description, super.key});

  final PokedexEntry entry;
  final String description;

  @override
  Widget build(BuildContext context) {
    final isSpeaking = context.select<PokedexAudioCubit, bool>(
      (cubit) => cubit.state.playing == .voice,
    );

    return Column(
      spacing: context.appSpacing.xs,
      children: <Widget>[
        if (entry.genus != null)
          Text(
            entry.genus!,
            textAlign: .center,
            style: context.appTextStyles.label.copyWith(
              color: context.appColors.textSecondary,
            ),
          ),
        Text(
          description,
          textAlign: .center,
          style: context.appTextStyles.body.copyWith(
            color: context.appColors.textPrimary,
          ),
        ),
        TextButton.icon(
          icon: Icon(isSpeaking ? Icons.stop : Icons.record_voice_over),
          label: Text(
            isSpeaking
                ? context.l10n.stopListeningButton
                : context.l10n.listenButton,
          ),
          onPressed: () => _toggle(context, isSpeaking: isSpeaking),
        ),
      ],
    );
  }

  Future<void> _toggle(BuildContext context, {required bool isSpeaking}) {
    final audio = context.read<PokedexAudioCubit>();
    if (isSpeaking) return audio.stop();

    return audio.speak(
      [entry.name, ?entry.genus, description].join('. '),
      languageCode: entry.languageCode,
    );
  }
}
