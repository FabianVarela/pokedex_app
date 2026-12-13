import 'package:material_ui/material_ui.dart';
import 'package:pokedex_ui/src/extensions/build_context_extensions.dart';

/// The search field of the Pokédex, with a button to clear it once it has
/// text.
class PokedexSearchField extends StatelessWidget {
  const new({
    required this.controller,
    required this.hintText,
    required this.clearTooltip,
    this.onChanged,
    super.key,
  });

  final TextEditingController controller;
  final String hintText;
  final String clearTooltip;
  final ValueChanged<String>? onChanged;

  void _clear() {
    controller.clear();
    onChanged?.call('');
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      textInputAction: TextInputAction.search,
      style: context.appTextStyles.body.copyWith(
        color: context.appColors.textPrimary,
      ),
      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: Icon(Icons.search, color: context.appColors.brand),
        suffixIcon: ValueListenableBuilder(
          valueListenable: controller,
          builder: (context, value, _) {
            if (value.text.isEmpty) return const SizedBox.shrink();
            return IconButton(
              tooltip: clearTooltip,
              icon: const Icon(Icons.close),
              onPressed: _clear,
            );
          },
        ),
      ),
    );
  }
}
