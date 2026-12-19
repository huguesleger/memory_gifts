import 'package:flutter/material.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/gift_form/presentation/cubit/gift_form_state.dart';
import 'package:memory_gifts/features/gift_form/presentation/model/gift_form_choices.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/gift_details_fields.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/gift_form_header.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/link_details_fields.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/recipient_section.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/save_gift_bar.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/visibility_section.dart';

class GiftFormScreen extends StatelessWidget {
  const GiftFormScreen({super.key, required this.form});

  final GiftFormReady form;

  @override
  Widget build(BuildContext context) {
    const gap = SizedBox(height: AppSpacing.l + 4);
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            GiftFormHeader(isWish: form.isWish, isEditing: form.isEditing),
            Expanded(
              child: ListView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                padding: const EdgeInsets.only(
                  top: AppSpacing.m,
                  bottom: AppSpacing.l,
                ),
                children: [
                  RecipientSection(form: form),
                  Padding(
                    padding: AppSpacing.paddingHorizontal,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        form.isFromLink
                            ? LinkDetailsFields(form: form)
                            : GiftDetailsFields(form: form),
                        gap,
                        VisibilitySection(form: form),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SaveGiftBar(
        isWish: form.isWish,
        isEditing: form.isEditing,
        submission: form.submission,
        canSubmit:
            !form.preview.isLoading &&
            (!form.isFromLink || form.title.trim().isNotEmpty),
      ),
    );
  }
}
