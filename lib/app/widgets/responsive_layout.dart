import 'package:pokedex_app/app/responsive/app_breakpoints.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

/// Builds [mobile] on phones and [tablet] otherwise.
class ResponsiveLayout extends StatelessWidget {
  const new({required this.mobile, required this.tablet, super.key});

  final WidgetBuilder mobile;
  final WidgetBuilder tablet;

  @override
  Widget build(BuildContext context) {
    return context.isMobile ? mobile(context) : tablet(context);
  }
}
