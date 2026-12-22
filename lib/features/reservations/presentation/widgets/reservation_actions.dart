import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/feedback/show_info.dart';
import 'package:memory_gifts/core/widgets/navigation/square_icon_button.dart';
import 'package:memory_gifts/features/gift/domain/entities/reservation.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reserved_item.dart';
import 'package:url_launcher/url_launcher.dart';

class ReservationActions extends StatelessWidget {
  const ReservationActions({
    super.key,
    required this.item,
    required this.isPending,
    required this.onBought,
    required this.onGiven,
  });

  final ReservedItem item;
  final bool isPending;
  final VoidCallback onBought;
  final VoidCallback onGiven;

  Future<void> _open(BuildContext context, String url) async {
    final opened = await launchUrl(
      Uri.parse(url.contains('://') ? url : 'https://$url'),
      mode: LaunchMode.externalApplication,
    ).catchError((_) => false);
    if (!opened && context.mounted) showInfo(context, t.giftDetail.linkError);
  }

  Widget _button(String label, IconData icon, VoidCallback onPressed) =>
      AppButton.primary(
        label: label,
        icon: Some(Icon(icon, size: 20)),
        isLoading: isPending,
        onPressed: isPending ? const None() : Some(onPressed),
      );

  @override
  Widget build(BuildContext context) => Row(
    spacing: AppSpacing.m - 4,
    children: [
      Expanded(
        child: switch (item.status) {
          ReservationReserved() => _button(
            t.reservations.markBought,
            LucideIcons.shoppingCart,
            onBought,
          ),
          ReservationBought() => _button(
            t.reservations.markGiven,
            LucideIcons.gift,
            onGiven,
          ),
          ReservationGiven() => const SizedBox.shrink(),
        },
      ),
      ...item.gift.url.match(
        () => const <Widget>[],
        (url) => [
          SquareIconButton(
            icon: LucideIcons.link,
            tooltip: t.reservations.openLink,
            background: AppColors.violet100,
            foreground: AppColors.violet600,
            border: AppColors.violet100,
            onTap: () => _open(context, url),
          ),
        ],
      ),
    ],
  );
}
