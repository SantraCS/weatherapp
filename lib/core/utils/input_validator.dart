class InputValidator {
  static String? validateCityName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter a city name';
    }
    if (value.trim().length < 2) {
      return 'City name must be at least 2 characters';
    }
    if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(value.trim())) {
      return 'City name can only contain letters and spaces';
    }
    return null;
  }
}