import 'package:flutter_test/flutter_test.dart';
import 'package:memory_gifts/features/auth/domain/rules/password_rule.dart';

void main() {
  test('chaque règle détecte son critère', () {
    expect(const PasswordMinLength().isMetBy('abcdefgh'), isTrue);
    expect(const PasswordMinLength().isMetBy('abcdefg'), isFalse);
    expect(const PasswordDigit().isMetBy('abc1'), isTrue);
    expect(const PasswordDigit().isMetBy('abc'), isFalse);
    expect(const PasswordUppercase().isMetBy('abcÉ'), isTrue);
    expect(const PasswordUppercase().isMetBy('abc'), isFalse);
    expect(const PasswordSpecial().isMetBy('abc!'), isTrue);
    expect(const PasswordSpecial().isMetBy('abc 1A'), isFalse);
  });

  test('un mot de passe valide respecte toutes les règles', () {
    expect(PasswordRule.allMetBy('Cadeau2026!'), isTrue);
    expect(PasswordRule.allMetBy('cadeau2026!'), isFalse);
    expect(PasswordRule.allMetBy('Cadeau!'), isFalse);
  });
}
