import 'package:pokedex_ui/pokedex_ui.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(name: 'colors', type: AppColors, path: '[Tokens]')
Widget colorTokens(BuildContext context) {
  final colors = context.appColors;
  final swatches = {
    'brand': colors.brand,
    'background': colors.background,
    'surface': colors.surface,
    'surfaceVariant': colors.surfaceVariant,
    'textPrimary': colors.textPrimary,
    'textSecondary': colors.textSecondary,
    'outline': colors.outline,
  };

  return ListView(
    padding: const EdgeInsets.all(24),
    children: [
      for (final MapEntry(:key, :value) in swatches.entries)
        ListTile(
          leading: CircleAvatar(backgroundColor: value),
          title: Text(key),
          subtitle: Text(
            '#${value.toARGB32().toRadixString(16).substring(2).toUpperCase()}',
          ),
        ),
    ],
  );
}

@widgetbook.UseCase(name: 'typography', type: AppTextStyles, path: '[Tokens]')
Widget typographyTokens(BuildContext context) {
  final samples = {
    'headline': context.appTextStyles.headline,
    'title': context.appTextStyles.title,
    'subtitle': context.appTextStyles.subtitle,
    'body': context.appTextStyles.body,
    'bodySmall': context.appTextStyles.bodySmall,
    'label': context.appTextStyles.label,
    'caption': context.appTextStyles.caption,
  };

  return ListView(
    padding: const EdgeInsets.all(24),
    children: [
      for (final MapEntry(:key, :value) in samples.entries)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Text('$key · Pikachu #025', style: value),
        ),
    ],
  );
}
