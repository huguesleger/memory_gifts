import 'package:flutter/material.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:toastification/toastification.dart';

void showInfo(BuildContext context, String message) {
  toastification
    ..dismissAll(delayForAnimation: false)
    ..show(
      context: context,
      type: ToastificationType.info,
      style: ToastificationStyle.flatColored,
      alignment: Alignment.topCenter,
      autoCloseDuration: const Duration(seconds: 2),
      primaryColor: AppColors.violet600,
      backgroundColor: AppColors.white,
      borderRadius: AppRadius.fieldBorder,
      title: Text(
        message,
        style: AppTypo.itemTitle.copyWith(color: AppColors.ink),
      ),
      showProgressBar: false,
      closeOnClick: true,
      dragToClose: true,
    );
}
