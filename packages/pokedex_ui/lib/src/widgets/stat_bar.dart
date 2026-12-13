import 'package:material_ui/material_ui.dart';
import 'package:pokedex_ui/src/extensions/build_context_extensions.dart';
import 'package:pokedex_ui/src/tokens/motion_tokens.dart';

/// A base stat: its short [label], its [value] and a bar that fills up to it.
class StatBar extends StatelessWidget {
  const new({
    required this.label,
    required this.value,
    required this.color,
    this.maxValue = 255,
    super.key,
  });

  final String label;
  final int value;
  final int maxValue;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final textStyles = context.appTextStyles;
    final spacing = context.appSpacing;

    return MergeSemantics(
      child: Row(
        children: [
          SizedBox(
            width: 48,
            child: Text(label, style: textStyles.label.copyWith(color: color)),
          ),
          SizedBox(
            width: 36,
            child: Text(
              value.toString().padLeft(3, '0'),
              style: textStyles.bodySmall.copyWith(
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
          SizedBox(width: spacing.xs),
          Expanded(
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: (value / maxValue).clamp(0.0, 1.0)),
              duration: MotionTokens.long,
              curve: MotionTokens.standard,
              builder: (context, progress, _) {
                return LinearProgressIndicator(
                  value: progress,
                  minHeight: 6,
                  color: color,
                  backgroundColor: color.withValues(alpha: 0.2),
                  borderRadius: .circular(context.appRadius.pill),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
