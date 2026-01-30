class AppValidators {
  // Валидация Email: проверка на пустоту и наличие символа '@'
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Пожалуйста, введите Email';
    }
    if (!value.contains('@')) {
      return 'Ошибка: в email должна быть "собачка" (@)';
    }
    return null;
  }

  // Валидация пароля: проверка на минимум 6 символов
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Пожалуйста, введите пароль';
    }
    if (value.length < 6) {
      return 'Пароль должен быть не менее 6 символов';
    }
    return null;
  }
}