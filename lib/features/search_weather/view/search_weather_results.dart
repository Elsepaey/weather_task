import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jordon_task/features/search_weather/cubit/search_weather_cubit.dart';

import '../../../core/theming/app_colors.dart';
import '../../../core/utils/app_responsive.dart';
import '../../../core/widgets/custom_snackbar.dart';
import '../../home/cubit/home_cubit.dart';

class WeatherResult extends StatelessWidget {
  const WeatherResult({super.key});

  IconData _getWeatherIcon(String condition) {
    final conditionLower = condition.toLowerCase();
    if (conditionLower.contains('sun') || conditionLower.contains('clear')) {
      return Icons.wb_sunny;
    } else if (conditionLower.contains('cloud')) {
      return Icons.cloud;
    } else if (conditionLower.contains('rain') || conditionLower.contains('drizzle')) {
      return Icons.grain;
    } else if (conditionLower.contains('snow')) {
      return Icons.ac_unit;
    } else if (conditionLower.contains('thunder') || conditionLower.contains('storm')) {
      return Icons.flash_on;
    }
    return Icons.wb_cloudy;
  }

  Color _getWeatherIconColor(String condition) {
    final conditionLower = condition.toLowerCase();
    if (conditionLower.contains('sun') || conditionLower.contains('clear')) {
      return AppColors.sunny;
    } else if (conditionLower.contains('cloud')) {
      return AppColors.cloudy;
    } else if (conditionLower.contains('rain') || conditionLower.contains('drizzle')) {
      return AppColors.rainy;
    }
    return AppColors.iconPrimary;
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SearchWeatherCubit, SearchWeatherState>(
      listener: (context, state) {
        if (state is SearchWeatherSaved) {
          CustomSnackBar.showSuccess(context, "Weather saved successfully!");
          context.read<HomeCubit>().loadWeatherEntries();
          Navigator.pop(context);
        }
      },
      builder: (context, state) {
        if (state is SearchWeatherLoading) {
          return Center(
            child: Padding(
              padding: EdgeInsets.all(32.s(context)),
              child: CircularProgressIndicator(color: AppColors.primary),
            ),
          );
        }

        if (state is SearchWeatherError) {
          return Container(
            padding: EdgeInsets.all(20.s(context)),
            decoration: BoxDecoration(
              color: AppColors.error.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12.s(context)),
              border: Border.all(color: AppColors.error.withValues(alpha: 0.3)),
            ),
            child: Row(
              children: [
                Icon(Icons.error_outline, color: AppColors.error, size: 24.s(context)),
                SizedBox(width: 12.w(context)),
                Expanded(
                  child: Text(
                    state.message,
                    style: TextStyle(color: AppColors.error, fontSize: 15.s(context)),
                  ),
                ),
              ],
            ),
          );
        }

        if (state is SearchWeatherLoaded) {
          final weather = state.weather;
          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(vertical: 24.h(context)),
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(28.s(context)),
                  decoration: BoxDecoration(
                    color: AppColors.cardBackground,
                    borderRadius: BorderRadius.circular(16.s(context)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // City Name & Condition
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                weather.cityName,
                                style: TextStyle(
                                  color: AppColors.textPrimary,
                                  fontSize: 28.s(context),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(height: 8.h(context)),
                              Text(
                                weather.condition,
                                style: TextStyle(
                                  color: AppColors.textSecondary,
                                  fontSize: 16.s(context),
                                ),
                              ),
                            ],
                          ),
                          Container(
                            padding: EdgeInsets.all(12.s(context)),
                            decoration: BoxDecoration(
                              color: _getWeatherIconColor(weather.condition).withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(12.s(context)),
                            ),
                            child: Icon(
                              _getWeatherIcon(weather.condition),
                              color: _getWeatherIconColor(weather.condition),
                              size: 40.s(context),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 24.h(context)),

                      // Temperature
                      Center(
                        child: Text(
                          '${weather.temperature.toStringAsFixed(0)}°C',
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 64.s(context),
                            fontWeight: FontWeight.w300,
                            height: 1,
                          ),
                        ),
                      ),
                      SizedBox(height: 24.h(context)),

                      // Humidity & Wind Speed
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          weatherDetailItem('Humidity', '${weather.humidity}%',context),
                          weatherDetailItem('Wind', '${weather.windSpeed} m/s',context),
                        ],
                      ),
                      SizedBox(height: 24.h(context)),

                      SizedBox(
                        width: double.infinity,
                        height: 52.h(context),
                        child: ElevatedButton(
                          onPressed: () => context.read<SearchWeatherCubit>().saveWeather(weather),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.s(context)),
                            ),
                          ),
                          child: Text(
                            'Save Entry',
                            style: TextStyle(fontSize: 16.s(context), fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }

// Helper widget for details

        return Center(
          child: Text(
            'Search for a city to see the weather.',
            style: TextStyle(color: AppColors.textSecondary, fontSize: 15.s(context)),
          ),
        );
      },
    );
  }
  Widget weatherDetailItem(String title, String value,BuildContext context) {
    return Column(
      spacing: 6.h(context),
      children: [Text(
        value,
        style: TextStyle(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w600,
          fontSize: 16.s(context),
        ),
      ),
        Text(
          title,
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: 14.s(context),
          ),
        ),

       
      ],
    );
  }

}
