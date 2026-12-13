import 'package:pokedex_ui/pokedex_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(name: 'default', type: PokemonCard)
Widget pokemonCard(BuildContext context) {
  final id = context.knobs.int.slider(
    label: 'id',
    initialValue: 25,
    min: 1,
    max: 1025,
  );

  return Center(
    child: SizedBox(
      width: 120,
      height: 140,
      child: PokemonCard(
        id: id,
        name: context.knobs.string(label: 'name', initialValue: 'pikachu'),
        isSelected: context.knobs.boolean(label: 'selected'),
        isFavorite: context.knobs.boolean(label: 'favorite'),
        onTap: () {},
        image: PokemonImage(
          url:
              'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/$id.png',
          pixelated: true,
        ),
      ),
    ),
  );
}

@widgetbook.UseCase(name: 'loading', type: PokemonCardSkeleton)
Widget pokemonCardSkeleton(BuildContext context) {
  return const Center(
    child: SizedBox(width: 120, height: 140, child: PokemonCardSkeleton()),
  );
}
