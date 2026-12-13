import 'package:go_router/go_router.dart';
import 'package:pokedex_app/app/router/app_routes.dart';
import 'package:pokedex_app/l10n/l10n.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

/// Shown for an address that is not part of the app, such as a mistyped
/// link on the web.
class NotFoundPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.appTitle)),
      body: MessageView(
        title: context.l10n.notFoundPageTitle,
        message: context.l10n.notFoundPageMessage,
        actionLabel: context.l10n.goHomeButton,
        onAction: () => context.go(AppRoutes.home),
      ),
    );
  }
}
