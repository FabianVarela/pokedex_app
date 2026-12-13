import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:pokedex_app/core/widgets/offline_banner.dart';
import 'package:pokedex_app/core/widgets/refresh_button.dart';
import 'package:pokedex_app/features/home/view/home_layout_scope.dart';
import 'package:pokedex_app/features/pokemon_detail/view/widgets/favorite_button.dart';
import 'package:pokedex_app/features/pokemon_detail/view/widgets/pokemon_info_card.dart';
import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

/// The loaded detail, painted in the color of the primary type.
///
/// From [wideLayoutWidth] up, as in landscape or beside the list on a big
/// screen, the artwork and the information sit side by side.
class PokemonDetailContent extends StatelessWidget {
  const new({
    required this.detail,
    required this.isShowingStoredData,
    required this.onRefresh,
    super.key,
  });

  static const wideLayoutWidth = 720.0;

  final PokemonDetail detail;
  final bool isShowingStoredData;

  /// Asks the API again, when the user pulls the information down or, on
  /// the web and desktop, clicks the refresh button.
  final RefreshCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    final typeName = (detail.types.firstOrNull ?? PokemonType.unknown).name;
    final onColor = context.typeColors.onColorOf(typeName);

    return Scaffold(
      backgroundColor: context.typeColors.of(typeName),
      appBar: AppBar(
        backgroundColor: context.typeColors.of(typeName),
        foregroundColor: onColor,
        automaticallyImplyLeading: !HomeLayoutScope.isTwoPaneOf(context),
        titleTextStyle: context.appTextStyles.headline.copyWith(color: onColor),
        title: Text(PokedexFormat.name(detail.summary.name)),
        actions: <Widget>[
          Center(
            child: Text(
              PokedexFormat.number(detail.summary.id),
              style: context.appTextStyles.subtitle.copyWith(color: onColor),
            ),
          ),
          RefreshButton(onRefresh: onRefresh, color: onColor),
          FavoriteButton(pokemon: detail.summary, color: onColor),
        ],
      ),
      body: SafeArea(
        top: false,
        child: Column(
          children: <Widget>[
            if (isShowingStoredData) const OfflineBanner(),
            Expanded(
              child: RefreshIndicator(
                onRefresh: onRefresh,
                child: LayoutBuilder(
                  builder: (_, constraints) {
                    return constraints.maxWidth >= wideLayoutWidth
                        ? _WideDetail(detail: detail, onColor: onColor)
                        : _CompactDetail(detail: detail, onColor: onColor);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CompactDetail extends StatelessWidget {
  const new({required this.detail, required this.onColor});

  final PokemonDetail detail;
  final Color onColor;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: Column(
        children: <Widget>[
          PokemonArtwork(detail: detail, onColor: onColor, size: 220),
          PokemonInfoCard(detail: detail),
        ],
      ),
    );
  }
}

class _WideDetail extends StatelessWidget {
  const new({required this.detail, required this.onColor});

  final PokemonDetail detail;
  final Color onColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Expanded(
          child: Center(
            child: PokemonArtwork(detail: detail, onColor: onColor, size: 300),
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: PokemonInfoCard(detail: detail),
          ),
        ),
      ],
    );
  }
}

/// The artwork over a faded Poké Ball, or the sprite when the API has no
/// artwork.
class PokemonArtwork extends StatelessWidget {
  const new({
    required this.detail,
    required this.onColor,
    required this.size,
    super.key,
  });

  final PokemonDetail detail;
  final Color onColor;
  final double size;

  @override
  Widget build(BuildContext context) {
    final artworkUrl = detail.artworkUrl;

    return SizedBox.square(
      dimension: size,
      child: Stack(
        alignment: .center,
        children: <Widget>[
          PokeballIcon(
            size: size * 0.9,
            color: onColor.withValues(alpha: 0.15),
          ),
          PokemonImage(
            url: artworkUrl ?? detail.summary.imageUrl,
            size: size * 0.85,
            pixelated: artworkUrl == null,
            semanticLabel: PokedexFormat.name(detail.summary.name),
            cacheManager: context.read<BaseCacheManager>(),
          ),
        ],
      ),
    );
  }
}
