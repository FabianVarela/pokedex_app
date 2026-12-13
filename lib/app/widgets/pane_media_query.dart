import 'package:pokedex_ui/pokedex_ui.dart';

/// Gives [child] the size of its pane as the size of its [MediaQuery], so
/// the breakpoints below it see the pane and not the whole window.
class PaneMediaQuery extends StatelessWidget {
  const new({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (_, constraints) => MediaQuery(
        data: MediaQuery.of(context).copyWith(size: constraints.biggest),
        child: child,
      ),
    );
  }
}
