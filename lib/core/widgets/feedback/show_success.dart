import 'package:flutter/material.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:toastification/toastification.dart';

void showSuccess(BuildContext context, String message) {
  toastification
    ..dismissAll(delayForAnimation: false)
    ..show(
      context: context,
      type: ToastificationType.success,
      style: ToastificationStyle.flatColored,
      alignment: Alignment.bottomCenter,
      autoCloseDuration: const Duration(seconds: 2),
      primaryColor: AppColors.mintDark,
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
