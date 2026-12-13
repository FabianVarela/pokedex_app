import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_app/app/widgets/pane_media_query.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import '../../helpers/helpers.dart';

void main() {
  group('PaneMediaQuery', () {
    testWidgets('gives its child the size of the pane', (tester) async {
      // Arrange
      late Size paneSize;

      // Act
      await tester.pumpApp(
        Row(
          children: [
            SizedBox(
              width: 380,
              child: PaneMediaQuery(
                child: Builder(
                  builder: (context) {
                    paneSize = MediaQuery.sizeOf(context);
                    return const SizedBox();
                  },
                ),
              ),
            ),
          ],
        ),
        size: const Size(1280, 800),
      );

      // Assert
      expect(paneSize.width, 380);
    });
  });
}
