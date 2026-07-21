import 'package:flutter_test/flutter_test.dart';
import 'package:jodate/core/utils/zodiac.dart';

void main() {
  test('Zodiac sign calculation test', () {
    expect(getZodiacSign(DateTime(1995, 7, 24)), 'Leo ♌');
    expect(getZodiacSign(DateTime(1999, 12, 25)), 'Capricorn ♑');
    expect(getZodiacSign(DateTime(2001, 3, 21)), 'Aries ♈');
  });
}
