import 'package:material_ui/material_ui.dart';
import 'package:pokedex_ui/src/extensions/build_context_extensions.dart';
import 'package:pokedex_ui/src/tokens/motion_tokens.dart';

/// The shape of a `PokemonCard` while its data loads, gently pulsing.
///
/// It stays still when the system asks to reduce motion.
class PokemonCardSkeleton extends StatefulWidget {
  const new({super.key});

  @override
  State<PokemonCardSkeleton> createState() => _PokemonCardSkeletonState();
}

class _PokemonCardSkeletonState extends State<PokemonCardSkeleton>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: MotionTokens.long * 2,
    lowerBound: 0.4,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1;
    } else {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return ExcludeSemantics(
      child: FadeTransition(
        opacity: _controller,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: colors.surfaceVariant,
            borderRadius: .circular(context.appRadius.md),
          ),
          child: const SizedBox.expand(),
        ),
      ),
    );
  }
}
