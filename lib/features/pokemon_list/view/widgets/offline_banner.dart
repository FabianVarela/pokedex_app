import 'package:pokedex_app/l10n/l10n.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

/// Tells that the Pokémon on screen come from the device because the API is
/// out of reach, so they may be outdated.
class OfflineBanner extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final spacing = context.appSpacing;

    return Semantics(
      liveRegion: true,
      child: ColoredBox(
        color: context.appColors.surfaceVariant,
        child: Padding(
          padding: .symmetric(horizontal: spacing.md, vertical: spacing.xs),
          child: Row(
            children: [
              Icon(
                Icons.cloud_off,
                size: 18,
                color: context.appColors.textSecondary,
              ),
              SizedBox(width: spacing.xs),
              Expanded(
                child: Text(
                  context.l10n.offlineBanner,
                  style: context.appTextStyles.bodySmall.copyWith(
                    color: context.appColors.textSecondary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
