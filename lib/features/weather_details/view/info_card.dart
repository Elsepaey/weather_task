import 'package:flutter/material.dart';
import 'package:jordon_task/core/utils/app_responsive.dart';

import '../../../core/theming/app_colors.dart';

class InfoCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final bool isFullWidth;

  const InfoCard({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    this.isFullWidth = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(18.s(context)),
      margin: EdgeInsets.only(bottom: 12.h(context)),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.divider.withValues(alpha: 0.3)),
      ),
      child: isFullWidth
          ? Row(
              spacing: 14.w(context),
              children: [
                Container(
                  padding: EdgeInsets.all(12.s(context)),
                  decoration: BoxDecoration(
                    color: AppColors.iconPrimary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    icon,
                    color: AppColors.iconPrimary,
                    size: 26.s(context),
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 14.s(context),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 4.h(context)),
                    Text(
                      value,
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 20.s(context),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.all(10.s(context)),
                  decoration: BoxDecoration(
                    color: AppColors.iconPrimary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    icon,
                    color: AppColors.iconPrimary,
                    size: 22.s(context),
                  ),
                ),
                SizedBox(height: 12.h(context)),
                Text(
                  label,
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13.s(context),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 4.h(context)),
                Text(
                  value,
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 18.s(context),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
    );
  }
}
