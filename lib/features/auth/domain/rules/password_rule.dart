sealed class PasswordRule {
  const PasswordRule();

  static const int minimumLength = 8;

  static const List<PasswordRule> all = [
    PasswordMinLength(),
    PasswordDigit(),
    PasswordUppercase(),
    PasswordSpecial(),
  ];

  static bool allMetBy(String password) =>
      all.every((rule) => rule.isMetBy(password));

  bool isMetBy(String password) => switch (this) {
    PasswordMinLength() => password.runes.length >= minimumLength,
    PasswordDigit() => RegExp(r'\p{N}', unicode: true).hasMatch(password),
    PasswordUppercase() => RegExp(r'\p{Lu}', unicode: true).hasMatch(password),
    PasswordSpecial() => RegExp(
      r'[^\p{L}\p{N}\s]',
      unicode: true,
    ).hasMatch(password),
  };
}

final class PasswordMinLength extends PasswordRule {
  const PasswordMinLength();
}

final class PasswordDigit extends PasswordRule {
  const PasswordDigit();
}

final class PasswordUppercase extends PasswordRule {
  const PasswordUppercase();
}

final class PasswordSpecial extends PasswordRule {
  const PasswordSpecial();
}
