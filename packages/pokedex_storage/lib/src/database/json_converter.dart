import 'dart:convert';

import 'package:drift/drift.dart';

/// Stores a value as JSON text, for the lists of a row that are always read
/// whole and never queried.
final class const JsonConverter<T>(final T Function(Object? json) _decode)
    extends TypeConverter<T, String> {
  @override
  T fromSql(String fromDb) => _decode(jsonDecode(fromDb));

  @override
  String toSql(T value) => jsonEncode(value);
}

List<String> decodeStringList(Object? json) =>
    List<String>.from(json! as List<Object?>);

Map<String, int> decodeIntMap(Object? json) =>
    Map<String, int>.from(json! as Map<String, Object?>);

Map<String, bool> decodeBoolMap(Object? json) =>
    Map<String, bool>.from(json! as Map<String, Object?>);

Map<String, String> decodeStringMap(Object? json) =>
    Map<String, String>.from(json! as Map<String, Object?>);

/// Texts by language code, such as the names of a species.
const stringMapConverter = JsonConverter<Map<String, String>>(decodeStringMap);
