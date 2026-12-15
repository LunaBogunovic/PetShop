import '../providers/user_provider.dart';

class MyValidators {
  MyValidators._();

  static String? displayNameValidator(String? value) {
    if (value == null || value.trim().length < 2) {
      return 'Unesite ime';
    }
    return null;
  }

  static String? emailValidator(String? value) {
    final text = value?.trim() ?? '';
    if (!RegExp(r'^\S+@\S+\.\S+$').hasMatch(text)) {
      return 'Unesite ispravan email';
    }
    return null;
  }

  static String? loginPasswordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Unesite lozinku';
    }
    return null;
  }

  static String? passwordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Unesite lozinku';
    }
    if (!UserProvider.passwordRule.hasMatch(value)) {
      return 'Najmanje 8 karaktera, malo slovo, veliko slovo i broj';
    }
    return null;
  }

  static String? repeatPasswordValidator({String? value, String? password}) {
    if (value != password) {
      return 'Lozinke se ne poklapaju';
    }
    return null;
  }
}