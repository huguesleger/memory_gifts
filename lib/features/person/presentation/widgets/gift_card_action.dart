import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/features/person/presentation/cubit/person_cubit.dart';
import 'package:memory_gifts/features/person/presentation/model/person_gift.dart';

class GiftCardAction extends StatelessWidget {
  const GiftCardAction({
    super.key,
    required this.item,
    required this.isPending,
  });

  final PersonGift item;
  final bool isPending;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PersonCubit>();
    return SizedBox(
      height: 48,
      child: switch (item.status) {
        GiftAvailable() => AppButton.tonal(
          label: isPending ? '…' : t.person.take,
          onPressed: isPending
              ? const None()
              : Some(() => cubit.reserve(item.gift)),
        ),
        GiftReservedByMe() => AppButton.outline(
          label: isPending ? '…' : t.person.reservedByMe,
          onPressed: Some(() => _confirmRelease(context, cubit)),
        ),
        GiftReservedBy(:final name) => _status(
          name.isEmpty
              ? t.person.reservedAnonymous
              : t.person.reservedBy(name: name.trim().split(' ').first),
        ),
        GiftBought(:final byMe) => _status(
          byMe ? t.person.boughtByMe : t.person.boughtOther,
        ),
      },
    );
  }

  Widget _status(String label) => Align(
    alignment: Alignment.center,
    child: Text(
      label,
      style: AppTypo.body.copyWith(
        fontWeight: FontWeight.w600,
        color: AppColors.mintDark,
      ),
    ),
  );

  void _confirmRelease(BuildContext context, PersonCubit cubit) =>
      showModalBottomSheet<void>(
        context: context,
        showDragHandle: true,
        backgroundColor: AppColors.white,
        builder: (sheetContext) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            child: AppButton.outline(
              label: t.person.release,
              onPressed: Some(() {
                Navigator.of(sheetContext).pop();
                cubit.cancel(item.gift);
              }),
            ),
          ),
        ),
      );
}
