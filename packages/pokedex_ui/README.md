# pokedex_ui

Sistema de diseño de la Pokédex, inspirado en el kit **Pokédex** de Figma Community: rojo Pokédex, escala de grises
neutra, tipografía Poppins y tarjetas blancas con banda gris.

## Capas

```
tokens/      Valores primitivos sin significado: ColorTokens, TypeColorTokens,
             SpacingTokens, RadiusTokens, TypographyTokens, TextStyleTokens,
             MotionTokens, BreakpointTokens
theme/       ThemeExtensions que dan un rol a cada token según el tema:
             AppColors, PokemonTypeColors, AppSpacing, AppRadius, AppShadows,
             AppTextStyles; y AppTheme.light / AppTheme.dark
widgets/     Componentes que solo leen los roles: PokemonCard,
             PokemonCardSkeleton, PokemonImage, TypeChip, StatBar,
             MessageView, PokedexSearchField, PokeballIcon
```

Los widgets nunca usan un token directo: leen el rol por `context` (`context.appColors.brand`,
`context.typeColors.of('fire')`, `context.appSpacing.md`). Para cambiar de tema basta con otra instancia de las
extensiones; el modo oscuro solo cambia `AppColors` y `AppShadows`.

## Decisiones

- **Poppins empaquetada:** la fuente va dentro del paquete (licencia OFL en `assets/fonts/OFL.txt`), así que funciona
  offline y en web sin pedir nada a Google Fonts.
- **Contraste en los tipos:** `PokemonTypeColors.onColorOf` elige texto oscuro sobre tipos claros (eléctrico, hielo) y
  blanco sobre el resto.
- **Imágenes offline:** `PokemonImage` usa `cached_network_image`, así que los sprites ya vistos se muestran sin red.
  Con `pixelated` los sprites de 96 px se escalan sin desenfocarse.
- **Breakpoints:** `WindowClass` (compact < 600, medium < 840, expanded < 1200, large) sigue las clases de tamaño de
  ventana de Material 3. `fitsTwoPanes` indica cuándo entra listado + detalle.
- **Escritorio:** `PokemonCard` se eleva con hover y con foco de teclado, y muestra un borde cuando está seleccionada.
- **Accesibilidad:** las tarjetas se leen como un único botón con nombre y número, los íconos decorativos se ocultan a
  lectores de pantalla y el skeleton respeta "reducir movimiento".
- **Textos sin traducir:** los componentes reciben los textos ya traducidos. `pokedex_ui` no depende de la l10n de la app.

## Catálogo

`widgetbook/` es un catálogo interactivo de tokens y componentes. Ver [widgetbook/README.md](widgetbook/README.md).

## Tests

```sh
very_good test --min-coverage 100
```
