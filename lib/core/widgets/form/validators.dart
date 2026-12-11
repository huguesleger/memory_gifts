import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';

final RegExp _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

Option<String> validateRequired(String value) =>
    value.isEmpty ? Some(t.common.validation.required) : const None();

Option<String> validateEmail(String value) => value.isEmpty
    ? Some(t.common.validation.required)
    : _emailPattern.hasMatch(value)
        ? const None()
        : Some(t.common.error.invalidEmail);

Option<String> validatePassword(String value) => value.length < 6
    ? Some(t.common.error.weakPassword)
    : const None();
