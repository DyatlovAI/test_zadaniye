import 'date_helpers.dart';

String? validateLetters(String? v, {required bool required}) {
  if (v == null || v.trim().isEmpty) {
    return required ? 'Обязательное поле' : null;
  }
  if (!RegExp(r'^[a-zA-Zа-яА-ЯёЁ\s]+$').hasMatch(v.trim())) {
    return 'Только буквы';
  }
  return null;
}

String? validateMiddleName(String? v) {
  if (v == null || v.trim().isEmpty) return null;
  if (!RegExp(r'^[a-zA-Zа-яА-ЯёЁ\s]+$').hasMatch(v.trim())) {
    return 'Только буквы';
  }
  return null;
}

String? validateBirthDate(String? v) {
  if (v == null || v.trim().isEmpty) return 'Обязательное поле';
  final date = parseDate(v);
  if (date == null) return 'Формат: ДД.ММ.ГГГГ';
  return null;
}

String? validatePhone(String? v) {
  if (v == null || v.trim().isEmpty) return 'Обязательное поле';
  final digits = v.replaceAll(RegExp(r'\D'), '');
  if (digits.length != 11 ||
      !digits.startsWith('7') ||
      digits == '70000000000') {
    return 'Введите корректный номер';
  }
  return null;
}

String? validateEmail(String? v) {
  if (v == null || v.trim().isEmpty) return null;
  const emailRegex = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
  if (!RegExp(emailRegex).hasMatch(v.trim())) {
    return 'Некорректный формат e-mail';
  }
  return null;
}

String? validateLicense(String? v) {
  if (v == null || v.trim().isEmpty) return 'Обязательное поле';
  final digits = v.replaceAll(RegExp(r'\D'), '');
  if (digits.length != 10) return 'Формат: 9999 999999';
  return null;
}

String? validateSts(String? v) {
  if (v == null || v.trim().isEmpty) return 'Обязательное поле';
  final digits = v.replaceAll(RegExp(r'\D'), '');
  if (digits.length != 10) return 'Формат: 9999 999999';
  return null;
}

String? validateRequired(String? v, [String message = 'Обязательное поле']) {
  if (v == null || v.trim().isEmpty) return message;
  return null;
}

String? validatePlate(String? v) {
  if (v == null || v.trim().isEmpty) return 'Обязательное поле';
  final cleaned = v.replaceAll(RegExp(r'\s+'), '');
  if (cleaned.length != 9) return 'Формат: X123XX XXX';
  if (!RegExp(r'^[A-Za-zА-Яа-яёЁ]\d{3}[A-Za-zА-Яа-яёЁ]{2}\d{3}$')
      .hasMatch(cleaned)) {
    return 'Формат: X123XX XXX (X — буквы, цифры)';
  }
  return null;
}
