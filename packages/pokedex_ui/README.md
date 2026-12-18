# pokedex_ui

Design system of the Pokédex, inspired by the **Pokédex** kit on Figma Community: Pokédex red, a neutral gray scale,
the Poppins typeface and white cards with a gray band.

## Layers

```
tokens/      Primitive values with no meaning: ColorTokens, TypeColorTokens,
             SpacingTokens, RadiusTokens, TypographyTokens, TextStyleTokens,
             MotionTokens
theme/       ThemeExtensions that give each token a role in a theme:
             AppColors, AppDevice, PokemonTypeColors, AppSpacing, AppRadius,
             AppShadows, AppTextStyles; and AppTheme.light / AppTheme.dark
widgets/     Components that only read the roles: PokemonCard,
             PokemonCardSkeleton, PokemonSliverGrid, PokemonImage, TypeChip, StatBar,
             MessageView, PokedexSearchField, PokeballIcon; and the parts of the
             device: PokedexLens, StatusLights, InsetScreen, PokedexHinge,
             PokedexLid, PokedexShell
```

Widgets never use a token directly: they read the role from the `context` (`context.appColors.brand`,
`context.typeColors.of('fire')`, `context.appSpacing.md`). Another theme is just another instance of the extensions;
dark mode only changes `AppColors` and `AppShadows`.

## Decisions

- **Bundled Poppins:** the font ships inside the package (OFL license in `assets/fonts/OFL.txt`), so it works offline
  and on the web without requesting anything from Google Fonts.
- **Contrast on types:** `PokemonTypeColors.onColorOf` picks dark text on light types (electric, ice) and white on the
  rest.
- **Offline images:** `PokemonImage` uses `cached_network_image` and accepts a `cacheManager`, so the sprites already
  seen show without a network. With `pixelated`, the 96 px sprites scale up without blurring.
- **No breakpoints:** the package does not decide layouts. Widgets that change with the space take it as a parameter
  (`PokemonSliverGrid.compact`), and the app decides it from its own breakpoints.
- **One grid for every list:** `PokemonSliverGrid` lays out the cards and builds only the visible ones; it receives an
  `itemBuilder`, so the list, the search, the favorites and the skeleton share the same columns.
- **Desktop:** `PokemonCard` lifts on hover and keyboard focus, and shows a border when it is selected.
- **Accessibility:** cards read as a single button with name and number, decorative icons are hidden from screen
  readers and the skeleton respects "reduce motion".
- **The device:** the app can look like the classic Pokédex opened like a book. `AppDevice` holds the colors of its
  shell and what lies on it, screen frames, lens and lights, and the parts are drawn with widgets and painters, an
  interpretation of the device with no official art. `PokedexLens` glows while it is active and stays lit without
  pulsing under "reduce motion"; `StatusLights` are hidden from screen readers, so the app tells the same state another
  way too. `PokedexLid` is the device closed, sized by its shorter side so it fits any screen. `PokedexShell` gives the
  navigation and the switches on the red shell colors that read on it.
- **Navigation:** the bar and the rail mark the selected destination in Pokédex red. Their colors per state come from
  `WidgetStateProperty.fromMap`, so two themes built alike are equal and `AnimatedTheme` has nothing to animate.
- **Untranslated texts:** components receive their texts already translated. `pokedex_ui` does not depend on the app's
  localizations.

## Catalog

`widgetbook/` is an interactive catalog of tokens and components. See [widgetbook/README.md](widgetbook/README.md).

## Tests

```sh
very_good test --min-coverage 100
```
