import 'package:pokedex_app/app/extensions/extensions.dart';
import 'package:pokedex_app/features/pokemon_detail/view/widgets/pokedex_entry_section.dart';
import 'package:pokedex_app/l10n/l10n.dart';
import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

/// The white card of the detail: the types, the entry of the Pokédex, the
/// physical data, the abilities and the base stats.
class PokemonInfoCard extends StatelessWidget {
  const new({required this.detail, this.entry, super.key});

  final PokemonDetail detail;

  /// The texts in the language of the app, once loaded: the entry and the
  /// names of the abilities.
  final PokedexEntry? entry;

  @override
  Widget build(BuildContext context) {
    final typeName = (detail.types.firstOrNull ?? PokemonType.unknown).name;
    final typeColor = context.typeColors.of(typeName);

    final isDarkType = ThemeData.estimateBrightnessForColor(typeColor) == .dark;
    final accent = isDarkType ? typeColor : context.appColors.textPrimary;

    final entry = this.entry;
    final description = entry?.description;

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
          if (entry != null && description != null) ...[
            SizedBox(height: context.appSpacing.md),
            _SectionTitle(text: context.l10n.pokedexEntryTitle, color: accent),
            SizedBox(height: context.appSpacing.sm),
            PokedexEntrySection(entry: entry, description: description),
          ],
          SizedBox(height: context.appSpacing.md),
          _SectionTitle(text: context.l10n.aboutTitle, color: accent),
          SizedBox(height: context.appSpacing.sm),
          PokemonAbout(
            detail: detail,
            abilityNames: entry?.abilityNames ?? const {},
          ),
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
  const new({required this.detail, this.abilityNames = const {}, super.key});

  final PokemonDetail detail;

  /// The name of each ability in the language of the app, by its API name.
  /// An ability without one shows its API name.
  final Map<String, String> abilityNames;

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
                    context.l10n.hiddenAbility(_abilityName(ability))
                  else
                    _abilityName(ability),
              ],
              label: context.l10n.abilitiesLabel,
            ),
          ),
        ],
      ),
    );
  }

  String _abilityName(PokemonAbility ability) {
    return abilityNames[ability.name] ?? PokedexFormat.name(ability.name);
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
        spacing: context.appSpacing.xs,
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
