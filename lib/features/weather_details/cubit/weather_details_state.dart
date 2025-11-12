part of 'weather_details_cubit.dart';

abstract class WeatherDetailsState {
  const WeatherDetailsState();
}

class WeatherDetailsInitial extends WeatherDetailsState {}

class WeatherDetailsLoading extends WeatherDetailsState {}

class WeatherDetailsLoaded extends WeatherDetailsState {
  final WeatherModel weather;

  const WeatherDetailsLoaded({required this.weather});
}

class WeatherDetailsError extends WeatherDetailsState {
  final String message;

  const WeatherDetailsError({required this.message});
}

class WeatherDetailsDeleted extends WeatherDetailsState {}