import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/theming/app_colors.dart';
import '../../../core/widgets/confiramation_dialoge.dart';
import '../../weather_details/view/weather_details_view.dart';
import '../cubit/home_cubit.dart';
import '../../../core/utils/app_responsive.dart';

class WeatherEntriesList extends StatelessWidget {
  const WeatherEntriesList({super.key});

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
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        if (state is HomeLoading) {
          return Center(
            child: CircularProgressIndicator(
              color: AppColors.primary,
            ),
          );
        }

        if (state is HomeError) {
          return Center(
            child: Text(
              'Error: ${state.message}',
              style: TextStyle(
                color: AppColors.error,
                fontSize: 16.s(context),
              ),
            ),
          );
        }

        if (state is HomeLoaded) {
          final entries = state.weatherEntries;

          if (entries.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.wb_cloudy_outlined,
                    size: 80.s(context),
                    color: AppColors.iconSecondary,
                  ),
                  SizedBox(height: 24.h(context)),
                  Text(
                    'No weather entries yet!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 20.s(context),
                      fontWeight: FontWeight.w600,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  SizedBox(height: 8.h(context)),
                  Text(
                    'Tap + to add one.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16.s(context),
                      color: AppColors.textTertiary,
                    ),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: EdgeInsets.symmetric(vertical: 8.h(context)),
            itemCount: entries.length,
            itemBuilder: (context, index) {
              final entry = entries[index];
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w(context), vertical: 8.h(context)),
                child: Material(
                  color: AppColors.cardBackground,
                  borderRadius: BorderRadius.circular(16.s(context)),
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => BlocProvider.value(
                            value: context.read<HomeCubit>(),
                            child: WeatherDetailsScreen(cityName: entry.cityName),
                          ),
                        ),
                      );
                    },
                    borderRadius: BorderRadius.circular(16.s(context)),
                    child: Padding(
                      padding: EdgeInsets.all(12.s(context)),
                      child: Row(
                        spacing: 10.w(context),
                        children: [

                          Container(
                            width: 60.s(context),
                            height: 60.s(context),
                            decoration: BoxDecoration(
                              color: AppColors.backgroundDark,
                              borderRadius: BorderRadius.circular(12.s(context)),
                            ),
                            child: Icon(
                              _getWeatherIcon(entry.condition),
                              color: _getWeatherIconColor(entry.condition),
                              size: 32.s(context),
                            ),
                          ),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  entry.cityName,
                                  style: TextStyle(
                                    color: AppColors.textPrimary,
                                    fontSize: 20.s(context),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                SizedBox(height: 4.h(context)),
                                Text(
                                  entry.condition,
                                  style: TextStyle(
                                    color: AppColors.textSecondary,
                                    fontSize: 15.s(context),
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                '${entry.temperature.toStringAsFixed(0)}°C',
                                style: TextStyle(
                                  color: AppColors.textPrimary,
                                  fontSize: 32.s(context),
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            ],
                          ),

                          InkWell(
                            onTap: () {
                              showDeleteDialog(context,entry.cityName);
                            },
                            borderRadius: BorderRadius.circular(8.s(context)),
                            child: Padding(
                              padding: EdgeInsets.all(8.s(context)),
                              child: Icon(
                                Icons.delete_outline,
                                color: AppColors.iconDelete,
                                size: 24.s(context),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        }

        return Center(
          child: CircularProgressIndicator(
            color: AppColors.primary,
          ),
        );
      },
    );
  }
  void showDeleteDialog(BuildContext context,String cityName) {
    ConfirmationDialog.show(
      context: context,
      title: 'Delete Entry',
      message: 'Are you sure you want to delete this weather entry? This action cannot be undone.',
      confirmText: 'Delete',
      cancelText: 'Cancel',
      confirmColor: AppColors.error,
      backgroundColor: AppColors.cardBackground,
      titleColor: AppColors.textPrimary,
      messageColor: AppColors.textSecondary,
      cancelColor: AppColors.textSecondary,
      icon: Icons.delete_outline_rounded,
      iconColor: AppColors.error,
      onConfirm: () {
        context.read<HomeCubit>().deleteWeatherEntry(cityName);
      },
    );
  }
}
