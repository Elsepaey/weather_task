import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jordon_task/core/utils/app_responsive.dart';
import 'package:jordon_task/features/search_weather/cubit/search_weather_cubit.dart';
import 'package:jordon_task/features/search_weather/view/search_weather_results.dart';
import '../../../core/repos/weather_repository.dart';
import '../../../core/theming/app_colors.dart';
import '../../../core/widgets/custom_search_field.dart';

class SearchWeatherScreen extends StatelessWidget {
  const SearchWeatherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SearchWeatherCubit(
        weatherRepository: WeatherRepository(),
      ),
      child: Scaffold(
        backgroundColor: AppColors.backgroundDark,
        appBar: AppBar(
          leading: InkWell(
              onTap: (){
                Navigator.of(context).pop();
              },
              child: Icon(Icons.arrow_back_ios)),
          title: Text(
            'Search Weather',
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
            preferredSize: const Size.fromHeight(1),
            child: Container(
              color: AppColors.divider,
              height: 1,
            ),
          ),
        ),
        body: const SearchWeatherContent(),
      ),
    );
  }
}

class SearchWeatherContent extends StatelessWidget {
  const SearchWeatherContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha:0.1),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Padding(
            padding:  EdgeInsets.all(10.s(context)),
            child: CustomSearchField(
              hintText: 'Enter city name',
              backgroundColor: AppColors.backgroundDark,
              borderColor: AppColors.primary,
              iconColor: AppColors.textTertiary,
              textColor: AppColors.textPrimary,
              onSearch: (query) {
                context.read<SearchWeatherCubit>().searchWeather(query);
              },
            ),
          ),
        ),

         Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(18.s(context)),
            child: WeatherResult(),
          ),
        ),
      ],
    );
  }
}
