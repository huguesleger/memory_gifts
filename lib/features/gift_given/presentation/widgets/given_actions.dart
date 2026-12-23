import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/shell/presentation/cubit/app_tab.dart';
import 'package:memory_gifts/features/shell/presentation/open_tab.dart';

class GivenActions extends StatelessWidget {
  const GivenActions({super.key});

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    spacing: AppSpacing.xs,
    children: [
      AppButton.light(
        label: t.giftGiven.seeReservations,
        onPressed: Some(() => openTab(const ReservationsTab())),
      ),
      AppButton.linkLight(
        label: t.giftGiven.close,
        onPressed: Some(() => Navigator.of(context).pop()),
      ),
    ],
  );
}
