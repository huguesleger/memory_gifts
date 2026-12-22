import 'package:flutter/material.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/loader/loading_screen.dart';
import 'package:memory_gifts/features/gift_form/presentation/cubit/gift_form_state.dart';
import 'package:memory_gifts/features/gift_form/presentation/model/gift_form_choices.dart';
import 'package:memory_gifts/features/gift_form/presentation/model/link_preview_status.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/filled_card.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/filled_texts.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/gift_fields.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/gift_form_header.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/link_banner.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/preview_warning.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/recipient_section.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/save_gift_bar.dart';

class GiftFormScreen extends StatelessWidget {
  const GiftFormScreen({super.key, required this.form});

  final GiftFormReady form;

  @override
  Widget build(BuildContext context) => LoadingScreen(
    isActive: form.preview.isLoading,
    child: Scaffold(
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
                  Padding(
                    padding: AppSpacing.paddingHorizontal,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        LinkBanner(initialUrl: form.url),
                        ...switch (form.preview) {
                          PreviewDone() ||
                          PreviewFailed() when hasFilled(form.preview) => [
                            const SizedBox(height: AppSpacing.m),
                            FilledCard(form: form),
                          ],
                          PreviewDone() ||
                          PreviewFailed() => const [PreviewWarning()],
                          NoPreview() || PreviewLoading() => const <Widget>[],
                        },
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.l),
                  RecipientSection(form: form),
                  const SizedBox(height: AppSpacing.l),
                  Padding(
                    padding: AppSpacing.paddingHorizontal,
                    child: GiftFields(form: form),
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
        canSubmit: !form.preview.isLoading,
      ),
    ),
  );
}
