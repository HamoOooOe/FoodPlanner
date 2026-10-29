import 'package:flutter_test/flutter_test.dart';
import 'package:foodplanner/utils/app_validators.dart';

void main() {
  group('AppValidators.required', () {
    test('rejects null, empty and blank', () {
      expect(AppValidators.required(null), isNotNull);
      expect(AppValidators.required(''), isNotNull);
      expect(AppValidators.required('   '), isNotNull);
    });
    test('accepts text', () => expect(AppValidators.required('x'), isNull));
  });

  group('AppValidators.email', () {
    test('rejects empty and malformed', () {
      expect(AppValidators.email(''), isNotNull);
      expect(AppValidators.email('abc'), isNotNull);
      expect(AppValidators.email('a@b'), isNotNull);
    });
    test('accepts valid, ignoring surrounding spaces', () {
      expect(AppValidators.email('user@example.com'), isNull);
      expect(AppValidators.email(' user+tag@mail.example.co '), isNull);
    });
  });

  group('AppValidators.password', () {
    test('rejects empty and shorter than 8', () {
      expect(AppValidators.password(''), isNotNull);
      expect(AppValidators.password('1234567'), isNotNull);
    });
    test('accepts 8 or more', () {
      expect(AppValidators.password('12345678'), isNull);
    });
  });
}
