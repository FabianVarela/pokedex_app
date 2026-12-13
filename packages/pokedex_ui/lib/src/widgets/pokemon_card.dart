import 'package:material_ui/material_ui.dart';
import 'package:pokedex_ui/src/extensions/build_context_extensions.dart';
import 'package:pokedex_ui/src/format/pokedex_format.dart';
import 'package:pokedex_ui/src/tokens/motion_tokens.dart';

/// A Pokémon in the grid: its number, its [image] and its name over a muted
/// band, as in the Pokédex design.
///
/// It raises under the pointer and when focused, so it reads as clickable on
/// desktop, and shows a border when [isSelected].
class PokemonCard extends StatefulWidget {
  const new({
    required this.id,
    required this.name,
    required this.image,
    this.onTap,
    this.isSelected = false,
    this.isFavorite = false,
    super.key,
  });

  final int id;
  final String name;
  final Widget image;
  final VoidCallback? onTap;
  final bool isSelected;
  final bool isFavorite;

  @override
  State<PokemonCard> createState() => _PokemonCardState();
}

class _PokemonCardState extends State<PokemonCard> {
  bool _isRaised = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final radius = BorderRadius.circular(context.appRadius.md);

    final spacing = context.appSpacing;
    final textStyles = context.appTextStyles;
    final shadows = context.appShadows;

    final name = PokedexFormat.name(widget.name);
    final number = PokedexFormat.number(widget.id);

    return Semantics(
      button: true,
      selected: widget.isSelected,
      label: '$name $number',
      excludeSemantics: true,
      child: AnimatedScale(
        scale: _isRaised ? 1.03 : 1,
        duration: MotionTokens.short,
        curve: MotionTokens.standard,
        child: AnimatedContainer(
          duration: MotionTokens.short,
          curve: MotionTokens.standard,
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: radius,
            boxShadow: _isRaised ? shadows.cardRaised : shadows.card,
            border: Border.all(
              color: widget.isSelected ? colors.brand : Colors.transparent,
              width: 2,
            ),
          ),
          child: Material(
            type: MaterialType.transparency,
            child: InkWell(
              borderRadius: radius,
              onTap: widget.onTap,
              onHover: _setRaised,
              onFocusChange: _setRaised,
              child: Stack(
                children: [
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: FractionallySizedBox(
                      widthFactor: 1,
                      child: Container(
                        height: 44,
                        decoration: BoxDecoration(
                          color: colors.surfaceVariant,
                          borderRadius: radius,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: .all(spacing.xs),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            if (widget.isFavorite)
                              Icon(
                                Icons.favorite,
                                key: const Key('pokemonCard_favorite'),
                                color: colors.brand,
                              ),
                            const Spacer(),
                            Text(
                              number,
                              style: textStyles.caption.copyWith(
                                color: colors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                        Expanded(child: Center(child: widget.image)),
                        SizedBox(
                          height: 28,
                          child: Center(
                            child: Text(
                              name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: textStyles.label.copyWith(
                                color: colors.textPrimary,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _setRaised(bool value) {
    if (value != _isRaised) setState(() => _isRaised = value);
  }
}
