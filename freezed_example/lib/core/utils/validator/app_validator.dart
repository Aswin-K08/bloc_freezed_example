typedef Validation = ({bool isValid, String? error});

enum ValidationType {
  email(r'^[^@]+@[^@]+\.[^@]+', 'Please enter a valid email'),
  password(r'^.{6,}$', 'Password must be at least 6 characters long'),
  username(r'^.{3,}$', 'Username must be at least 3 characters long'),
  phoneNumber(r'^\+?[0-9]{10,12}$', 'Please enter a valid phone number');

  const ValidationType(this._pattern, this._message);

  final String _pattern;
  final String _message;
}

extension ValidationTypeExtension on ValidationType {
  Validation validate(String? value) => switch (value) {
    null || '' => (isValid: false, error: 'Please enter a $name'),
    final String val when !RegExp(_pattern).hasMatch(val) => (
      isValid: false,
      error: _message,
    ),
    _ => (isValid: true, error: null),
  };

  String? call(String? value) => validate(value).error;
}
