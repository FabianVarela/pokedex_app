import 'package:flutter/foundation.dart';
import 'package:pokedex_app/l10n/l10n.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

/// Reloads a screen with a click, where pull to refresh is out of reach.
///
/// Flutter does not drag scroll views with a mouse, so on the web and on
/// desktop a [RefreshIndicator] cannot be pulled. The button shows only
/// there, and turns into a spinner while [onRefresh] runs.
class RefreshButton extends StatefulWidget {
  const new({required this.onRefresh, this.color, super.key});

  final RefreshCallback onRefresh;
  final Color? color;

  /// Whether the usual pointer of the platform is a mouse.
  static bool get isMousePlatform {
    final isDesktop = switch (defaultTargetPlatform) {
      .macOS || .windows || .linux => true,
      .android || .iOS || .fuchsia => false,
    };
    return kIsWeb || isDesktop;
  }

  @override
  State<RefreshButton> createState() => _RefreshButtonState();
}

class _RefreshButtonState extends State<RefreshButton> {
  bool _isRefreshing = false;

  @override
  Widget build(BuildContext context) {
    if (!RefreshButton.isMousePlatform) return const SizedBox.shrink();

    return IconButton(
      tooltip: context.l10n.refreshTooltip,
      color: widget.color,
      onPressed: _isRefreshing ? null : _refresh,
      icon: _isRefreshing
          ? SizedBox.square(
              dimension: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: widget.color ?? IconTheme.of(context).color,
              ),
            )
          : const Icon(Icons.refresh),
    );
  }

  Future<void> _refresh() async {
    setState(() => _isRefreshing = true);
    try {
      await widget.onRefresh();
    } finally {
      if (mounted) setState(() => _isRefreshing = false);
    }
  }
}
