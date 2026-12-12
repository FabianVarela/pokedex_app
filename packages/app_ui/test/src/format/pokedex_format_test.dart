import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('PokedexFormat.number', () {
    test('pads to three digits', () {
      // Act & Assert
      expect(PokedexFormat.number(1), '#001');
      expect(PokedexFormat.number(25), '#025');
      expect(PokedexFormat.number(151), '#151');
    });

    test('keeps longer numbers whole', () {
      // Act & Assert
      expect(PokedexFormat.number(10278), '#10278');
    });
  });

  group('PokedexFormat.name', () {
    test('capitalizes each word', () {
      // Act & Assert
      expect(PokedexFormat.name('pikachu'), 'Pikachu');
      expect(PokedexFormat.name('mr-mime'), 'Mr Mime');
      expect(PokedexFormat.name('clefable-mega'), 'Clefable Mega');
    });

    test('ignores repeated dashes', () {
      // Act & Assert
      expect(PokedexFormat.name('a--b'), 'A B');
    });
  });
}
