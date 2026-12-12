import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:mocktail/mocktail.dart';

class MockHttpClientAdapter extends Mock implements HttpClientAdapter;

/// Matches any call to [HttpClientAdapter.fetch].
Future<ResponseBody> Function() anyFetch(MockHttpClientAdapter adapter) =>
    () => adapter.fetch(any(), any(), any());

ResponseBody jsonBody(Object? data, {int statusCode = 200}) {
  return ResponseBody.fromString(
    jsonEncode(data),
    statusCode,
    headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    },
  );
}
