import 'package:pokedex_app/app/extensions/extensions.dart';
import 'package:pokedex_app/l10n/l10n.dart';
import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

/// The end of the list: a spinner while the next page loads, or why it
/// failed and a button to try again.
class LoadMoreFooter extends StatelessWidget {
  const new({
    required this.isLoading,
    required this.onRetry,
    this.failure,
    super.key,
  });

  final bool isLoading;
  final Failure? failure;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final spacing = context.appSpacing;
    final error = failure;

    final Widget child;
    if (isLoading) {
      child = const Center(child: CircularProgressIndicator());
    } else if (error != null) {
      child = Column(
        children: <Widget>[
          Text(
            '${context.l10n.loadMoreFailure} ${error.message(context.l10n)}',
            textAlign: .center,
            style: context.appTextStyles.bodySmall,
          ),
          SizedBox(height: spacing.xs),
          TextButton(onPressed: onRetry, child: Text(context.l10n.retryButton)),
        ],
      );
    } else {
      child = const SizedBox.shrink();
    }

    return Padding(
      padding: .fromLTRB(spacing.md, 0, spacing.md, spacing.lg),
      child: child,
    );
  }
}
