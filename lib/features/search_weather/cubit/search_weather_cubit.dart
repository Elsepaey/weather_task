import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/models/weather_model.dart';
import '../../../core/repos/weather_repository.dart';
part 'search_weather_state.dart';

class SearchWeatherCubit extends Cubit<SearchWeatherState> {
  final WeatherRepository weatherRepository;

  SearchWeatherCubit({required this.weatherRepository}) : super(SearchWeatherInitial());

  void searchWeather(String cityName) async {
    emit(SearchWeatherLoading());

    try {
      final weather = await weatherRepository.getWeatherByCity(cityName);
      emit(SearchWeatherLoaded(weather: weather));
    } catch (e) {
      emit(SearchWeatherError(message: e.toString()));
    }
  }

  void saveWeather(WeatherModel weather) async {
    try {
      await weatherRepository.saveWeather(weather);
      emit(SearchWeatherSaved());
    } catch (e) {
      emit(SearchWeatherError(message: 'Failed to save: $e'));
    }
  }

  void reset() {
    emit(SearchWeatherInitial());
  }
}