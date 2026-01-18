extension StringX on String {
  bool get isValidEmail => RegExp(r'^\S+@\S+\.\S+$').hasMatch(this);
  bool get isValidPassword => length >= 6;
  bool get isValidUsername => length >= 3;
  bool get isPhoneNumber => RegExp(r'^\+?[0-9]{10,12}$').hasMatch(this);
}
