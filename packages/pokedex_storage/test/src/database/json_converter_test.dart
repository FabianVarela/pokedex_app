import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_storage/src/database/json_converter.dart';

void main() {
  group('JsonConverter', () {
    test('round-trips a value through JSON text', () {
      // Arrange
      const converter = JsonConverter<Map<String, int>>(decodeIntMap);
      const value = {'hp': 35, 'speed': 90};

      // Act
      final sql = converter.toSql(value);

      // Assert
      expect(sql, '{"hp":35,"speed":90}');
      expect(converter.fromSql(sql), value);
    });

    test('decodes lists of strings and maps of booleans', () {
      // Act & Assert
      expect(
        const JsonConverter<List<String>>(decodeStringList).fromSql('["a"]'),
        ['a'],
      );
      expect(
        const JsonConverter<Map<String, bool>>(decodeBoolMap)
            .fromSql('{"a":true}'),
        {'a': true},
      );
    });
  });
}
