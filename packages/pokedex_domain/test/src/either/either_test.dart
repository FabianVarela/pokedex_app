import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:test/test.dart';

void main() {
  group('Either', () {
    const Either<String, int> left = Left('error');
    const Either<String, int> right = Right(2);

    group('fold', () {
      test('calls only onLeft for a Left', () {
        // Act
        final result = left.fold(
          (value) => 'left: $value',
          (_) => fail('onRight should not be called'),
        );

        // Assert
        expect(result, 'left: error');
      });

      test('calls only onRight for a Right', () {
        // Act
        final result = right.fold(
          (_) => fail('onLeft should not be called'),
          (value) => 'right: $value',
        );

        // Assert
        expect(result, 'right: 2');
      });
    });

    group('map', () {
      test('transforms the value of a Right', () {
        // Act & Assert
        expect(
          right.map((value) => '${value * 2}'),
          const Right<String, String>('4'),
        );
      });

      test('keeps a Left without calling transform', () {
        // Act & Assert
        expect(
          left.map<String>((_) => fail('transform should not be called')),
          const Left<String, String>('error'),
        );
      });
    });

    group('equality', () {
      test('compares by value', () {
        // Act & Assert
        expect(
          const Right<String, List<int>>([1]),
          const Right<String, List<int>>([1]),
        );
        expect(
          const Left<List<int>, int>([1]),
          const Left<List<int>, int>([1]),
        );
        expect(right, isNot(const Right<String, int>(3)));
        expect(left, isNot(const Left<String, int>('other')));
      });

      test('a Left never equals a Right with the same value', () {
        // Act & Assert
        expect(const Left<int, int>(1), isNot(const Right<int, int>(1)));
      });
    });
  });
}
