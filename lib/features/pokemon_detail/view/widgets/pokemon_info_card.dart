import 'package:pokedex_app/core/extensions/extensions.dart';
import 'package:pokedex_app/l10n/l10n.dart';
import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

/// The white card of the detail: the types, the physical data, the
/// abilities and the base stats.
class PokemonInfoCard extends StatelessWidget {
  const new({required this.detail, super.key});

  final PokemonDetail detail;

  @override
  Widget build(BuildContext context) {
    final typeName = (detail.types.firstOrNull ?? PokemonType.unknown).name;
    final typeColor = context.typeColors.of(typeName);

    final isDarkType = ThemeData.estimateBrightnessForColor(typeColor) == .dark;
    final accent = isDarkType ? typeColor : context.appColors.textPrimary;

    return Container(
      margin: .all(context.appSpacing.xxs),
      padding: .all(context.appSpacing.md),
      decoration: BoxDecoration(
        color: context.appColors.surface,
        borderRadius: .circular(context.appRadius.lg),
      ),
      child: Column(
        crossAxisAlignment: .stretch,
        children: <Widget>[
          Wrap(
            alignment: .center,
            spacing: context.appSpacing.xs,
            runSpacing: context.appSpacing.xs,
            children: <Widget>[
              for (final type in detail.types)
                TypeChip(type: type.name, label: type.label(context.l10n)),
            ],
          ),
          SizedBox(height: context.appSpacing.md),
          _SectionTitle(text: context.l10n.aboutTitle, color: accent),
          SizedBox(height: context.appSpacing.sm),
          PokemonAbout(detail: detail),
          SizedBox(height: context.appSpacing.lg),
          _SectionTitle(text: context.l10n.baseStatsTitle, color: accent),
          SizedBox(height: context.appSpacing.sm),
          for (final stat in detail.stats)
            Padding(
              padding: .symmetric(vertical: context.appSpacing.xxs),
              child: StatBar(
                label: stat.kind.label(context.l10n),
                value: stat.value,
                color: typeColor,
              ),
            ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const new({required this.text, required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: .center,
      style: context.appTextStyles.subtitle.copyWith(color: color),
    );
  }
}

/// The weight, the height and the abilities, in three columns.
class PokemonAbout extends StatelessWidget {
  const new({required this.detail, super.key});

  final PokemonDetail detail;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        children: <Widget>[
          Expanded(
            child: _AboutItem(
              icon: Icons.monitor_weight_outlined,
              values: [context.l10n.weightValue(detail.weightInKilograms)],
              label: context.l10n.weightLabel,
            ),
          ),
          const VerticalDivider(),
          Expanded(
            child: _AboutItem(
              icon: Icons.straighten,
              values: [context.l10n.heightValue(detail.heightInMeters)],
              label: context.l10n.heightLabel,
            ),
          ),
          const VerticalDivider(),
          Expanded(
            child: _AboutItem(
              values: <String>[
                for (final ability in detail.abilities)
                  if (ability.isHidden)
                    context.l10n.hiddenAbility(PokedexFormat.name(ability.name))
                  else
                    PokedexFormat.name(ability.name),
              ],
              label: context.l10n.abilitiesLabel,
            ),
          ),
        ],
      ),
    );
  }
}

class _AboutItem extends StatelessWidget {
  const new({required this.values, required this.label, this.icon});

  final List<String> values;
  final String label;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return MergeSemantics(
      child: Column(
        children: <Widget>[
          for (final value in values)
            Row(
              mainAxisAlignment: .center,
              children: <Widget>[
                if (icon != null) ...[
                  Icon(icon, size: 16, color: context.appColors.textPrimary),
                  SizedBox(width: context.appSpacing.xxs),
                ],
                Flexible(
                  child: Text(
                    value,
                    textAlign: .center,
                    style: context.appTextStyles.bodySmall.copyWith(
                      color: context.appColors.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
          const Spacer(),
          SizedBox(height: context.appSpacing.xs),
          Text(
            label,
            style: context.appTextStyles.caption.copyWith(
              color: context.appColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
