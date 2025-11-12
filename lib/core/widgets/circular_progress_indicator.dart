import 'package:flutter/material.dart';
import 'package:jordon_task/core/utils/app_responsive.dart';

import '../../core/theming/app_colors.dart';

Widget customCircularProgressIndicator(BuildContext context) {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Center(
      child: SizedBox(
        height: 40.h(context),
        width: 40.h(context),
        child: CircularProgressIndicator(
          strokeWidth: 4.w(context),
          color: AppColors.primary,
          backgroundColor: AppColors.sunny,
        ),
      ),
    ),
  );
}
