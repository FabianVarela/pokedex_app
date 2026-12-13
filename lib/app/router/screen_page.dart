import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

/// The page of every route, which shows [child] with the transition of the
/// platform:
///
/// - iOS and macOS: [CupertinoPageRoute], which slides from the right and
///   goes back with a swipe from the edge.
/// - The web: the transition of Android, whatever the browser runs on, so
///   the site looks the same on every device.
/// - Android and the rest: [MaterialPageRoute], with the transition of the
///   theme (predictive back on Android).
///
/// With [animated] off it shows up with no transition, as the detail does
/// beside the list.
final class ScreenPage<T> extends Page<T> {
  const new({
    required this.child,
    this.animated = true,
    @visibleForTesting this.isWeb = kIsWeb,
    super.key,
  });

  final Widget child;
  final bool animated;
  final bool isWeb;

  @override
  Route<T> createRoute(BuildContext context) {
    if (!animated) {
      return PageRouteBuilder<T>(
        settings: this,
        transitionDuration: Duration.zero,
        reverseTransitionDuration: Duration.zero,
        pageBuilder: (context, _, _) => _pageChild(context),
      );
    }
    if (isWeb) return _WebPageRoute<T>(settings: this, builder: _pageChild);

    return switch (defaultTargetPlatform) {
      .iOS ||
      .macOS => CupertinoPageRoute<T>(settings: this, builder: _pageChild),
      _ => MaterialPageRoute<T>(settings: this, builder: _pageChild),
    };
  }

  Widget _pageChild(BuildContext context) {
    return (ModalRoute.settingsOf(context)! as ScreenPage<Object?>).child;
  }
}

/// A [MaterialPageRoute] with the transition of Android on any platform.
///
/// The theme picks the transition by platform, and a browser on an iPhone
/// or a Mac reports iOS or macOS, so the web sets it here.
final class _WebPageRoute<T> extends MaterialPageRoute<T> {
  new({required super.builder, super.settings});

  static const _transition = FadeForwardsPageTransitionsBuilder();

  @override
  Duration get transitionDuration => _transition.transitionDuration;

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return _transition.buildTransitions(
      this,
      context,
      animation,
      secondaryAnimation,
      child,
    );
  }
}
