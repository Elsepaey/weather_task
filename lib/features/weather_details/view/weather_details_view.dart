import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jordon_task/core/utils/app_responsive.dart';
import 'package:jordon_task/features/weather_details/cubit/weather_details_cubit.dart';
import 'package:jordon_task/features/weather_details/view/weather_details_content.dart';
import '../../../core/repos/weather_repository.dart';
import '../../../core/theming/app_colors.dart';
import '../../../core/widgets/confiramation_dialoge.dart';
import '../../home/cubit/home_cubit.dart';

class WeatherDetailsScreen extends StatelessWidget {
  final String cityName;

  const WeatherDetailsScreen({super.key, required this.cityName});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => WeatherDetailsCubit(
        weatherRepository: WeatherRepository(),
        weatherId: cityName,
      ),
      child: Builder(
        builder: (context) {
          return Scaffold(
            backgroundColor: AppColors.backgroundDark,
            appBar: AppBar(
              actions: [deleteButton(context)],
              leading: InkWell(
                onTap: () => Navigator.of(context).pop(),
                child: Icon(Icons.arrow_back_ios, size: 20.s(context)),
              ),
              title: Text(
                'Weather Details',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 20.s(context),
                  fontWeight: FontWeight.w600,
                ),
              ),
              backgroundColor: AppColors.backgroundDark,
              elevation: 0,
              iconTheme: IconThemeData(color: AppColors.textPrimary),
              bottom: PreferredSize(
                preferredSize: Size.fromHeight(1.h(context)),
                child: Container(
                  color: AppColors.divider,
                  height: 1.h(context),
                ),
              ),
            ),
            body: const WeatherDetailsContent(),
          );
        },
      ),
    );
  }

  Widget deleteButton(BuildContext context) {
    return InkWell(
      onTap: () {
        final cubit = context.read<WeatherDetailsCubit>();
        showDeleteDialog(context, cubit);
      },
      child: Container(
        margin: EdgeInsets.only(right: 12.w(context)),
        padding: EdgeInsets.all(8.s(context)),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(10.s(context)),
        ),
        child: Icon(Icons.delete_outline, size: 22.s(context)),
      ),
    );
  }
  void showDeleteDialog(BuildContext context, WeatherDetailsCubit cubit) {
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
        cubit.deleteWeather();
        context.read<HomeCubit>().loadWeatherEntries();
      },
    );
  }
}

