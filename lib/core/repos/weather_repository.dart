import 'package:dio/dio.dart';
import 'package:jordon_task/core/utils/app_constants.dart';
import '../models/weather_model.dart';
import '../services/hive_service.dart';

class WeatherRepository {
  final Dio dio = Dio();


  Future<WeatherModel> getWeatherByCity(String cityName) async {
    try {
      final response = await dio.get(
        '${AppConstants.baseUrl}/weather',
        queryParameters: {
          'q': cityName,
          'appid': AppConstants.weatherApiKey,
          'units': 'metric',
        },
      );

      if (response.statusCode == 200) {
        return WeatherModel.fromJson(response.data);
      } else {
        throw Exception('Failed to load weather data');
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        throw Exception('City not found');
      }
      throw Exception('Failed to fetch weather data: ${e.message}');
    }
  }

  Future<void> saveWeather(WeatherModel weather) async {
    await HiveService.saveWeather(weather);
  }

  List<WeatherModel> getAllWeatherEntries() {
    return HiveService.getAllWeatherEntries();
  }

  Future<void> deleteWeather(String id) async {
    await HiveService.deleteWeather(id);
  }

  WeatherModel? getWeatherCityName(String cityName) {
    return HiveService.getWeatherByCity(cityName);
  }
}