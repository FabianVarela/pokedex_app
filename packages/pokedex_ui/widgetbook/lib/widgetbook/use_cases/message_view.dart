import 'package:pokedex_ui/pokedex_ui.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(name: 'error', type: MessageView)
Widget errorMessage(BuildContext context) {
  return MessageView(
    title: 'No connection',
    message: 'Check your network and try again.',
    actionLabel: 'Retry',
    onAction: () {},
  );
}

@widgetbook.UseCase(name: 'empty', type: MessageView)
Widget emptyMessage(BuildContext context) {
  return const MessageView(
    title: 'No Pokémon found',
    message: 'Try another name or number.',
  );
}
