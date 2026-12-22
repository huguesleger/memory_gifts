import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/gift_form/presentation/cubit/gift_form_state.dart';
import 'package:memory_gifts/features/gift_form/presentation/model/gift_form_choices.dart';
import 'package:memory_gifts/features/gift_form/presentation/model/visibility_mode.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/form_section.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/visibility_sheet.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/visibility_texts.dart';

class VisibilityCard extends StatelessWidget {
  const VisibilityCard({super.key, required this.form});

  final GiftFormReady form;

  @override
  Widget build(BuildContext context) => FormSection(
    label: form.isWish ? t.giftForm.whoSeesWish : t.giftForm.whoSeesIdea,
    error: Option.of(t.giftForm.groupsError).filter((_) => form.hasGroupsError),
    child: Material(
      color: AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.cardBorder,
        side: const BorderSide(color: AppColors.violet100, width: 1.5),
      ),
      child: InkWell(
        borderRadius: AppRadius.cardBorder,
        onTap: () => showVisibilitySheet(context),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.m + 2),
          child: Row(
            spacing: AppSpacing.m,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.violet100,
                  borderRadius: AppRadius.fieldBorder,
                ),
                child: Icon(switch (form.mode) {
                  GroupsMode() => LucideIcons.users,
                  PrivateMode() => LucideIcons.lock,
                }, color: AppColors.violet600),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      visibilityTitle(form),
                      style: GoogleFonts.inter(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        color: AppColors.ink,
                      ),
                    ),
                    Text(
                      visibilitySummary(form),
                      style: GoogleFonts.inter(
                        fontSize: 15,
                        height: 1.4,
                        color: AppColors.ink2,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                t.giftForm.edit,
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.violet600,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
