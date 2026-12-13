import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokedex_app/app/cubit/theme/theme_cubit.dart';
import 'package:pokedex_app/l10n/l10n.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

/// Switches between the light and dark theme.
class ThemeToggleButton extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    return IconButton(
      tooltip: context.l10n.themeToggleTooltip,
      icon: Icon(brightness == .dark ? Icons.light_mode : Icons.dark_mode),
      onPressed: () => context.read<ThemeCubit>().toggle(brightness),
    );
  }
}
