import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/models/weather_model.dart';
import '../../../core/repos/weather_repository.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final WeatherRepository weatherRepository;

  HomeCubit({required this.weatherRepository}) : super(HomeInitial());

  void loadWeatherEntries() {
    try {
      final entries = weatherRepository.getAllWeatherEntries();
      emit(HomeLoaded(weatherEntries: entries));
    } catch (e) {
      emit(HomeError(message: 'Failed to load weather entries: $e'));
    }
  }

  void deleteWeatherEntry(String cityName) {
    try {
      final currentState = state;
      if (currentState is HomeLoaded) {
        weatherRepository.deleteWeather(cityName);
        final updatedEntries = weatherRepository.getAllWeatherEntries();
        emit(HomeLoaded(weatherEntries: updatedEntries));
      }
    } catch (e) {
      emit(HomeError(message: 'Failed to delete entry: $e'));
    }
  }
}