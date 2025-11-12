part of 'home_cubit.dart';

abstract class HomeState {
  const HomeState();
}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<WeatherModel> weatherEntries;

  const HomeLoaded({required this.weatherEntries});
}

class HomeError extends HomeState {
  final String message;

  const HomeError({required this.message});
}