class ApiConstants {
  // Option 1: OpenWeatherMap (requires valid API key)
  static const String baseUrl = 'https://api.openweathermap.org/data/2.5';
  static const String apiKey = '47bf0778e7a67ae798ee24b8afecd177'; // Replace with your actual API key
  static const String weatherEndpoint = '/weather';

  // Option 2: WeatherAPI.com (alternative with generous free tier)
  static const String weatherApiBaseUrl = 'https://api.weatherapi.com/v1';
  static const String weatherApiKey = 'YOUR_WEATHERAPI_KEY'; // Get from weatherapi.com
  static const String weatherApiEndpoint = '/current.json';

  // Weather icon URLs
  static String getIconUrl(String iconCode) {
    return 'https://openweathermap.org/img/wn/$iconCode@2x.png';
  }

  // WeatherAPI icon URL
  static String getWeatherApiIconUrl(String iconUrl) {
    return 'https:$iconUrl';
  }
}