import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_app/app/cubit/cubit.dart';
import 'package:pokedex_app/app/widgets/language_menu_button.dart';
import 'package:pokedex_app/app/widgets/theme_toggle_button.dart';
import 'package:pokedex_app/features/favorites/favorites.dart';
import 'package:pokedex_app/features/favorites/view/widgets/favorites_content.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import '../../../helpers/helpers.dart';

void main() {
  group('FavoritesView', () {
    testWidgets('shows the favorites under their title', (tester) async {
      // Arrange
      final favorites = MockFavoritesCubit();
      whenListen(
        favorites,
        const Stream<FavoritesState>.empty(),
        initialState: const FavoritesState(status: .success),
      );

      // Act
      await tester.pumpApp(
        const FavoritesView(),
        dependencies: TestDependencies(favoritesCubit: favorites),
      );

      // Assert
      expect(find.widgetWithText(AppBar, 'Favorites'), findsOneWidget);
      expect(find.byType(FavoritesContent), findsOneWidget);
      expect(find.byType(LanguageMenuButton), findsOneWidget);
      expect(find.byType(ThemeToggleButton), findsOneWidget);
    });
  });
}
