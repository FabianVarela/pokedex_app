import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokedex_app/features/pokemon_detail/cubit/pokedex_audio/pokedex_audio_cubit.dart';
import 'package:pokedex_app/l10n/l10n.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

/// Plays the cry at [url], or stops it while it plays.
class CryButton extends StatelessWidget {
  const new({required this.url, required this.color, super.key});

  final String url;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final isPlaying = context.select<PokedexAudioCubit, bool>(
      (cubit) => cubit.state.playing == .cry,
    );

    return IconButton(
      tooltip: isPlaying
          ? context.l10n.stopCryTooltip
          : context.l10n.playCryTooltip,
      isSelected: isPlaying,
      color: color,
      icon: const Icon(Icons.volume_up_outlined),
      selectedIcon: const Icon(Icons.stop_circle_outlined),
      onPressed: () => _toggle(context, isPlaying: isPlaying),
    );
  }

  Future<void> _toggle(BuildContext context, {required bool isPlaying}) {
    final audio = context.read<PokedexAudioCubit>();
    return isPlaying ? audio.stop() : audio.playCry(url);
  }
}
