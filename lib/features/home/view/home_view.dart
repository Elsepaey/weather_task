import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jordon_task/features/home/view/weather_enteries_list.dart';
import '../../../core/repos/weather_repository.dart';
import '../../../core/theming/app_colors.dart';
import '../../search_weather/view/search_weather_view.dart';
import '../cubit/home_cubit.dart';
import '../../../core/utils/app_responsive.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit(
        weatherRepository: WeatherRepository(),
      )..loadWeatherEntries(),
      child: Builder(
        builder: (context) {
          return Scaffold(
            backgroundColor: AppColors.backgroundDark,
            appBar: AppBar(
              title: Row(
                children: [
                  Icon(
                    Icons.wb_sunny_outlined,
                    color: AppColors.textPrimary,
                    size: 28.s(context),
                  ),
                  SizedBox(width: 12.w(context)),
                  Text(
                    'Weather App',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 20.s(context),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              backgroundColor: AppColors.backgroundDark,
              elevation: 0,
              bottom: PreferredSize(
                preferredSize: Size.fromHeight(1.h(context)),
                child: Container(
                  color: AppColors.divider,
                  height: 1.h(context),
                ),
              ),
            ),
            body: const WeatherEntriesList(),
            floatingActionButton: FloatingActionButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => BlocProvider.value(
                      value: context.read<HomeCubit>(),
                      child: const SearchWeatherScreen(),
                    ),
                  ),
                );
              },
              backgroundColor: AppColors.primary,
              elevation: 8,
              child: Icon(
                Icons.add,
                color: Colors.white,
                size: 32.s(context),
              ),
            ),
          );
        },
      ),
    );
  }
}
