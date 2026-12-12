import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:test/test.dart';

void main() {
  group('Failure', () {
    test('compares by type', () {
      expect(const NetworkFailure(), const NetworkFailure());
      expect(const NotFoundFailure(), const NotFoundFailure());
      expect(const CacheFailure(), const CacheFailure());
      expect(const UnexpectedFailure(), const UnexpectedFailure());
      expect(const NetworkFailure(), isNot(const CacheFailure()));
    });

    test('has no fields beyond its type', () {
      expect(const NetworkFailure().props, isEmpty);
    });

    test('ServerFailure compares by status code', () {
      expect(
        const ServerFailure(statusCode: 500),
        const ServerFailure(statusCode: 500),
      );
      expect(
        const ServerFailure(statusCode: 500),
        isNot(const ServerFailure(statusCode: 503)),
      );
    });
  });
}
