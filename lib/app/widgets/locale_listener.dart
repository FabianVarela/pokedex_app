import 'package:pokedex_ui/pokedex_ui.dart';

/// Calls [listener] with the locale of the app when [child] is first built
/// and each time the locale changes, whether the user picks another
/// language or the app follows the one of the system.
///
/// Like a `BlocListener`, it hands [listener] a context below it, which can
/// read what the providers above [child] create.
class LocaleListener extends StatefulWidget {
  const new({required this.listener, required this.child, super.key});

  final void Function(BuildContext context, Locale locale) listener;
  final Widget child;

  @override
  State<LocaleListener> createState() => _LocaleListenerState();
}

class _LocaleListenerState extends State<LocaleListener> {
  Locale? _locale;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final locale = Localizations.localeOf(context);
    if (locale == _locale) return;

    _locale = locale;
    widget.listener(context, locale);
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
