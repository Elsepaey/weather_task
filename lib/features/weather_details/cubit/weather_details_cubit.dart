import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/models/weather_model.dart';
import '../../../core/repos/weather_repository.dart';

part 'weather_details_state.dart';

class WeatherDetailsCubit extends Cubit<WeatherDetailsState> {
  final WeatherRepository weatherRepository;
  final String weatherId;

  WeatherDetailsCubit({
    required this.weatherRepository,
    required this.weatherId,
  }) : super(WeatherDetailsInitial()) {
    loadWeatherDetails();
  }

  void loadWeatherDetails() {
    emit(WeatherDetailsLoading());

    try {
      final weather = weatherRepository.getWeatherCityName(weatherId);
      if (weather != null) {
        emit(WeatherDetailsLoaded(weather: weather));
      } else {
        emit(const WeatherDetailsError(message: 'Weather entry not found'));
      }
    } catch (e) {
      emit(WeatherDetailsError(message: 'Failed to load details: $e'));
    }
  }

  void deleteWeather() async {
    try {
      await weatherRepository.deleteWeather(weatherId);
      emit(WeatherDetailsDeleted());
    } catch (e) {
      emit(WeatherDetailsError(message: 'Failed to delete: $e'));
    }
  }
}