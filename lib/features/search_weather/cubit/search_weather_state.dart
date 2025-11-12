part of 'search_weather_cubit.dart';

abstract class SearchWeatherState {
  const SearchWeatherState();
}

class SearchWeatherInitial extends SearchWeatherState {}

class SearchWeatherLoading extends SearchWeatherState {}

class SearchWeatherLoaded extends SearchWeatherState {
  final WeatherModel weather;

  const SearchWeatherLoaded({required this.weather});
}

class SearchWeatherError extends SearchWeatherState {
  final String message;

  const SearchWeatherError({required this.message});
}

class SearchWeatherSaved extends SearchWeatherState {}