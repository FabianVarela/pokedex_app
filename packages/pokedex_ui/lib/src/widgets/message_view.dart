import 'package:material_ui/material_ui.dart';
import 'package:pokedex_ui/src/extensions/build_context_extensions.dart';
import 'package:pokedex_ui/src/widgets/pokeball_icon.dart';

/// A centered message for empty and error states, with an optional action
/// such as "Retry".
class MessageView extends StatelessWidget {
  const new({
    required this.title,
    this.message,
    this.actionLabel,
    this.onAction,
    this.illustration,
    super.key,
  });

  final String title;
  final String? message;
  final String? actionLabel;
  final VoidCallback? onAction;
  final Widget? illustration;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;
    final textStyles = context.appTextStyles;

    final label = actionLabel;
    final description = message;

    return Center(
      child: SingleChildScrollView(
        padding: .all(spacing.lg),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 360),
          child: Column(
            mainAxisSize: .min,
            children: [
              illustration ??
                  PokeballIcon(
                    size: 72,
                    color: colors.textSecondary.withValues(alpha: 0.4),
                  ),
              SizedBox(height: spacing.md),
              Semantics(
                liveRegion: true,
                child: Text(
                  title,
                  textAlign: .center,
                  style: textStyles.subtitle.copyWith(
                    color: colors.textPrimary,
                  ),
                ),
              ),
              if (description != null) ...[
                SizedBox(height: spacing.xs),
                Text(
                  description,
                  textAlign: .center,
                  style: textStyles.body.copyWith(color: colors.textSecondary),
                ),
              ],
              if (label != null && onAction != null) ...[
                SizedBox(height: spacing.lg),
                FilledButton(onPressed: onAction, child: Text(label)),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
