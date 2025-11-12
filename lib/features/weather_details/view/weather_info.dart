import 'package:flutter/material.dart';
import 'package:jordon_task/core/models/weather_model.dart';
import 'package:jordon_task/core/utils/app_responsive.dart';

import '../../../core/theming/app_colors.dart';
import 'info_card.dart';

class WeatherInfo extends StatelessWidget {
  final WeatherModel weather;

  const WeatherInfo({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(vertical: 24.h(context)),
      child: Column(
        children: [

          Container(
            margin: EdgeInsets.symmetric(horizontal: 24.w(context)),
            padding: EdgeInsets.all(28.s(context)),
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.circular(24.s(context)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.2),
                  blurRadius: 20.s(context),
                  offset: Offset(0, 8.h(context)),
                )
              ],
            ),
            child: Column(
              children: [
                Text(
                  weather.cityName,
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 28.s(context),
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 24.h(context)),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      _getWeatherIcon(weather.condition),
                      color: _getWeatherIconColor(weather.condition),
                      size: 80.s(context),
                    ),
                    SizedBox(width: 20.w(context)),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${weather.temperature.toStringAsFixed(0)}°',
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 60.s(context),
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                        SizedBox(height: 4.h(context)),
                        Text(
                          weather.condition,
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 16.s(context),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),

          SizedBox(height: 24.h(context)),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w(context)),
            child: Column(
              children: [
                Row(

                  children: [
                    Expanded(
                      child: InfoCard(
                        icon: Icons.thermostat,
                        label: 'Temperature',
                        value: '${weather.temperature.toStringAsFixed(1)}°C',
                      ),
                    ),
                    SizedBox(width: 12.w(context)),
                    Expanded(
                      child: InfoCard(
                        icon: Icons.water_drop,
                        label: 'Humidity',
                        value: '${weather.humidity}%',
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12.h(context)),
                InfoCard(
                  icon: Icons.air,
                  label: 'Wind Speed',
                  value: '${weather.windSpeed} km/h',
                  isFullWidth: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  IconData _getWeatherIcon(String condition) {
    final lower = condition.toLowerCase();
    if (lower.contains('sun') || lower.contains('clear')) return Icons.wb_sunny;
    if (lower.contains('cloud')) return Icons.cloud;
    if (lower.contains('rain') || lower.contains('drizzle')) return Icons.grain;
    if (lower.contains('snow')) return Icons.ac_unit;
    if (lower.contains('thunder') || lower.contains('storm')) return Icons.flash_on;
    return Icons.wb_cloudy;
  }

  Color _getWeatherIconColor(String condition) {
    final lower = condition.toLowerCase();
    if (lower.contains('sun') || lower.contains('clear')) return AppColors.sunny;
    if (lower.contains('cloud')) return AppColors.cloudy;
    if (lower.contains('rain') || lower.contains('drizzle')) return AppColors.rainy;
    return AppColors.iconPrimary;
  }
}
