import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/constants/api_constants.dart';
import '../../core/error/exceptions.dart';
import '../models/weather_model.dart';

abstract class WeatherRemoteDataSource {
  Future<WeatherModel> getWeather(String cityName);
}

class WeatherRemoteDataSourceImpl implements WeatherRemoteDataSource {
  final http.Client client;

  const WeatherRemoteDataSourceImpl({required this.client});

  @override
  Future<WeatherModel> getWeather(String cityName) async {
    try {
      final uri = Uri.parse(
        '${ApiConstants.baseUrl}${ApiConstants.weatherEndpoint}?q=$cityName&appid=${ApiConstants.apiKey}&units=metric',
      );

      final response = await client.get(uri);

      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        return WeatherModel.fromJson(jsonResponse);
      } else if (response.statusCode == 404) {
        throw const ServerException('City not found');
      } else if (response.statusCode == 401) {
        throw const ServerException('Invalid API key');
      } else {
        throw ServerException('Server error: ${response.statusCode}');
      }
    } catch (e) {
      if (e is ServerException) {
        rethrow;
      }
      throw ServerException('Failed to fetch weather data: ${e.toString()}');
    }
  }
}