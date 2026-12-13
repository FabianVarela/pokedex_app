import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pokedex_ui/src/extensions/build_context_extensions.dart';
import 'package:pokedex_ui/src/tokens/motion_tokens.dart';
import 'package:pokedex_ui/src/widgets/pokeball_icon.dart';

/// The image of a Pokémon, cached on the device so it shows offline.
///
/// While it loads, and if it fails, it shows a faded Poké Ball.
class PokemonImage extends StatelessWidget {
  const new({
    required this.url,
    this.size,
    this.pixelated = false,
    this.semanticLabel,
    this.cacheManager,
    super.key,
  });

  final String url;

  /// The width and height. Without it, the image takes the space it gets.
  final double? size;

  /// Keeps the pixels of small sprites sharp when they are scaled up.
  final bool pixelated;

  final String? semanticLabel;

  /// Where the images are cached. Defaults to the cache of the app.
  final BaseCacheManager? cacheManager;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      image: true,
      label: semanticLabel,
      excludeSemantics: true,
      child: CachedNetworkImage(
        imageUrl: url,
        cacheManager: cacheManager,
        width: size,
        height: size,
        fit: BoxFit.contain,
        filterQuality: pixelated ? FilterQuality.none : FilterQuality.medium,
        fadeInDuration: MotionTokens.short,
        placeholder: (_, _) {
          return const _ImagePlaceholder(key: Key('pokemonImage_loading'));
        },
        errorWidget: (_, _, _) {
          return const _ImagePlaceholder(key: Key('pokemonImage_error'));
        },
      ),
    );
  }
}

class _ImagePlaceholder extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (_, constraints) {
        final side = constraints.biggest.shortestSide;
        return Center(
          child: PokeballIcon(
            size: side.isFinite ? side * 0.5 : 24,
            color: context.appColors.textSecondary.withValues(alpha: 0.3),
          ),
        );
      },
    );
  }
}
