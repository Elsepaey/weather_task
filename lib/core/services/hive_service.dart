import 'package:hive_flutter/adapters.dart';

import '../models/weather_model.dart';
import '../models/weather_model_adapter.dart';


class HiveService {
  static const String _boxName = 'weather_entries';
  static late Box<WeatherModel> _weatherBox;

  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(WeatherModelAdapter());
    _weatherBox = await Hive.openBox<WeatherModel>(_boxName);
  }

  static Future<void> saveWeather(WeatherModel weather) async {
    // Use city name as key to ensure uniqueness
    await _weatherBox.put(weather.cityName.toLowerCase(), weather);
  }

  static List<WeatherModel> getAllWeatherEntries() {
    return _weatherBox.values.toList();
  }

  static Future<void> deleteWeather(String cityName) async {
    await _weatherBox.delete(cityName.toLowerCase());
  }

  static WeatherModel? getWeatherByCity(String cityName) {
    return _weatherBox.get(cityName.toLowerCase());
  }

  static Future<void> clearAll() async {
    await _weatherBox.clear();
  }

  // Helper method to check if city exists
  static bool containsCity(String cityName) {
    return _weatherBox.containsKey(cityName.toLowerCase());
  }
}