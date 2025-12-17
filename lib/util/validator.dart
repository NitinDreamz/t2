
class Validator {
  static String? mandatoryValidator(dynamic value) {
    if (value == null || value == "") {
      return 'This field is required';
    }
    return null;
  }

  static String? numberValidator(
    String? value, {
    bool isRequired = true,
    int? min,
    int? max,
    String fieldLabel = 'This field',
  }) {
    if ((value == null || value.trim().isEmpty)) {
      return isRequired ? '$fieldLabel is required' : null;
    }
    final number = value.length;

    if (min != null && number < min) {
      return '$fieldLabel must be at least $min';
    }
    if (max != null && number > max) {
      return '$fieldLabel must be at most $max';
    }
    return null; // valid!
  }


  static String? nameValidator(
    String? value, {
    int minLength = 2,
    int maxLength = 50,
  }) {
    if (value == null || value.isEmpty) {
      return 'Name cannot be empty.';
    }
    final trimmedValue = value.trim();
    final RegExp nameRegex = RegExp(r"^[a-zA-Z\s'-]+$");
    if (!nameRegex.hasMatch(trimmedValue)) {
      return 'Name can only contain letters, spaces, hyphens, and apostrophes.';
    }

    return null;
  }

  static String? addressValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Address cannot be empty';
    }
    // Added ',' to the character set
    if (!RegExp(r'^[a-zA-Z0-9\s\-\/\.,]+$').hasMatch(value)) {
      return 'Invalid address. Only letters, numbers, spaces, -, /, ., and , are allowed.';
    }
    return null;
  }

  static String? mobileValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Mobile number cannot be empty';
    }
    if (!RegExp(r'^[0-9]{10}$').hasMatch(value)) {
      return 'Enter a valid 10-digit mobile number';
    }
    return null;
  }
}
