import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_weather.dart';
import 'weather_event.dart';
import 'weather_state.dart';

class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
  final GetWeather getWeather;

  WeatherBloc({required this.getWeather}) : super(WeatherInitial()) {
    on<GetWeatherEvent>(_onGetWeatherEvent);
    on<RefreshWeatherEvent>(_onRefreshWeatherEvent);
  }

  Future<void> _onGetWeatherEvent(
      GetWeatherEvent event,
      Emitter<WeatherState> emit,
      ) async {
    emit(WeatherLoading());
    final result = await getWeather(event.cityName);
    result.fold(
          (failure) => emit(WeatherError(message: failure.message)),
          (weather) => emit(WeatherLoaded(weather: weather)),
    );
  }

  Future<void> _onRefreshWeatherEvent(
      RefreshWeatherEvent event,
      Emitter<WeatherState> emit,
      ) async {
    final result = await getWeather(event.cityName);
    result.fold(
          (failure) => emit(WeatherError(message: failure.message)),
          (weather) => emit(WeatherLoaded(weather: weather)),
    );
  }
}
