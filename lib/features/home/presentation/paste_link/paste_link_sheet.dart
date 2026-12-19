import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/features/home/presentation/paste_link/copied_link_card.dart';
import 'package:memory_gifts/features/home/presentation/paste_link/or_divider.dart';
import 'package:memory_gifts/features/home/presentation/paste_link/paste_link_cubit.dart';
import 'package:memory_gifts/features/home/presentation/paste_link/paste_link_state.dart';

Future<Option<String>> showPasteLinkSheet(BuildContext context) =>
    showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      backgroundColor: AppColors.white,
      builder: (_) => BlocProvider(
        create: (_) => PasteLinkCubit()..readClipboard(),
        child: const PasteLinkSheet(),
      ),
    ).then(Option.fromNullable);

class PasteLinkSheet extends StatelessWidget {
  const PasteLinkSheet({super.key});

  @override
  Widget build(BuildContext context) {
    void choose(String link) => Navigator.of(context).pop(link);
    return Padding(
      padding: EdgeInsets.fromLTRB(
        24,
        0,
        24,
        MediaQuery.viewInsetsOf(context).bottom + AppSpacing.l,
      ),
      child: BlocBuilder<PasteLinkCubit, PasteLinkState>(
        builder: (context, state) => Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              t.home.pasteLinkTitle,
              style: AppTypo.displayTitle.copyWith(fontSize: 26),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              t.home.pasteLinkSubtitle,
              style: AppTypo.body.copyWith(fontSize: 16),
            ),
            const SizedBox(height: AppSpacing.l),
            ...state.copied.match(
              () => const <Widget>[],
              (link) => [
                CopiedLinkCard(link: link, onUse: () => choose(link)),
                const SizedBox(height: AppSpacing.l),
                OrDivider(label: t.home.orPasteHere),
                const SizedBox(height: AppSpacing.l),
              ],
            ),
            TextField(
              onChanged: context.read<PasteLinkCubit>().type,
              keyboardType: TextInputType.url,
              autocorrect: false,
              decoration: InputDecoration(
                hintText: t.home.linkFieldHint,
                prefixIcon: const Padding(
                  padding: EdgeInsets.only(left: 18, right: 10),
                  child: Icon(LucideIcons.link, size: 22),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.l),
            AppButton.primary(
              label: t.home.kContinue,
              onPressed: state.typedLink.map(
                (link) =>
                    () => choose(link),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
