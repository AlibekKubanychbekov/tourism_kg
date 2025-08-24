extension EmailValidationExtension on String {
  bool isValidateEmail() {
    final emailReg =
        RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,4}$');
    return emailReg.hasMatch(this);
  }
}
