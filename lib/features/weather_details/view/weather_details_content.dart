import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jordon_task/core/utils/app_responsive.dart';
import 'package:jordon_task/features/weather_details/view/weather_info.dart';

import '../../../core/theming/app_colors.dart';
import '../../../core/widgets/custom_snackbar.dart';
import '../cubit/weather_details_cubit.dart';

class WeatherDetailsContent extends StatelessWidget {
  const WeatherDetailsContent({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<WeatherDetailsCubit, WeatherDetailsState>(
      listener: (context, state) {
        if (state is WeatherDetailsDeleted) {
          CustomSnackBar.showSuccess(context, "Weather entry deleted");
          Navigator.pop(context);
        }
      },
      builder: (context, state) {
        if (state is WeatherDetailsLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is WeatherDetailsError) {
          return Center(
            child: Text(
              'Error: ${state.message}',
              style: TextStyle(color: AppColors.error, fontSize: 16.s(context)),
            ),
          );
        }

        if (state is WeatherDetailsLoaded) {
          return WeatherInfo(weather: state.weather);
        }

        return const SizedBox.shrink();
      },
    );
  }
}
