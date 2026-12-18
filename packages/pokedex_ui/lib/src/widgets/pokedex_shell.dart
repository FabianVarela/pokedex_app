import 'package:material_ui/material_ui.dart';
import 'package:pokedex_ui/src/extensions/build_context_extensions.dart';

/// The red shell of the Pokédex, with the controls that lie on it.
///
/// Navigation bars, rails and switches in [child] take colors that read on
/// the shell, in place of the ones the theme gives them on a surface.
class PokedexShell extends StatelessWidget {
  const new({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final device = context.appDevice;

    final unselectedIcon = IconThemeData(color: device.onShellMuted);
    final label = TextTheme.of(context).labelMedium
        ?.copyWith(color: device.onShell);

    return ColoredBox(
      color: device.shell,
      child: NavigationBarTheme(
        data: NavigationBarTheme.of(context).copyWith(
          backgroundColor: device.shell,
          indicatorColor: device.shellIndicator,
          iconTheme: WidgetStateProperty.fromMap({
            WidgetState.selected: IconThemeData(color: device.onShell),
            WidgetState.any: unselectedIcon,
          }),
          labelTextStyle: WidgetStatePropertyAll(label),
        ),
        child: NavigationRailTheme(
          data: NavigationRailTheme.of(context).copyWith(
            backgroundColor: device.shell,
            indicatorColor: device.shellIndicator,
            selectedIconTheme: IconThemeData(color: device.onShell),
            unselectedIconTheme: unselectedIcon,
            selectedLabelTextStyle: label,
            unselectedLabelTextStyle: label,
          ),
          child: SwitchTheme(
            data: SwitchTheme.of(context).copyWith(
              thumbColor: WidgetStatePropertyAll(device.onShell),
              trackColor: WidgetStateProperty.fromMap({
                WidgetState.selected: device.lightYellow,
                WidgetState.any: device.shellEdge,
              }),
              trackOutlineColor: WidgetStatePropertyAll(device.onShell),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
