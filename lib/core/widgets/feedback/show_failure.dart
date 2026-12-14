import 'package:flutter/material.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/core/failures/failure_message.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:toastification/toastification.dart';

void showFailure(BuildContext context, Failure failure) {
  toastification
    ..dismissAll(delayForAnimation: false)
    ..show(
      context: context,
      type: ToastificationType.error,
      style: ToastificationStyle.flatColored,
      alignment: Alignment.bottomCenter,
      autoCloseDuration: const Duration(seconds: 4),
      primaryColor: AppColors.error,
      backgroundColor: AppColors.white,
      borderRadius: AppRadius.fieldBorder,
      title: Text(
        failureMessage(failure),
        maxLines: 3,
        style: AppTypo.itemTitle.copyWith(color: AppColors.ink),
      ),
      showProgressBar: false,
      closeOnClick: true,
      dragToClose: true,
    );
}
