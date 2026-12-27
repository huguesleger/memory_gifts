import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/avatar/person_avatar.dart';
import 'package:memory_gifts/core/widgets/skeleton/app_skeletonizer.dart';
import 'package:memory_gifts/features/gift_detail/presentation/cubit/gift_detail_cubit.dart';
import 'package:memory_gifts/features/gift_detail/presentation/cubit/gift_detail_state.dart';
import 'package:memory_gifts/features/gift_detail/presentation/model/detail_status.dart';
import 'package:memory_gifts/features/gift_detail/presentation/model/detail_texts.dart';
import 'package:memory_gifts/features/gift_detail/presentation/widgets/delete_sheet.dart';
import 'package:memory_gifts/features/gift_detail/presentation/widgets/detail_header.dart';
import 'package:memory_gifts/features/gift_detail/presentation/widgets/detail_title_block.dart';
import 'package:memory_gifts/features/gift_detail/presentation/widgets/link_card.dart';
import 'package:memory_gifts/features/gift_detail/presentation/widgets/more_sheet.dart';
import 'package:memory_gifts/features/gift_detail/presentation/widgets/note_card.dart';
import 'package:memory_gifts/features/gift_detail/presentation/widgets/status_card.dart';
import 'package:memory_gifts/features/gift_detail/presentation/widgets/visibility_line.dart';
import 'package:memory_gifts/features/gift_form/presentation/open_gift_form.dart';

class GiftDetailScreen extends StatelessWidget {
  const GiftDetailScreen({
    super.key,
    required this.state,
    this.isLoading = false,
  });

  final GiftDetailLoaded state;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final view = state.view;
    final cubit = context.read<GiftDetailCubit>();
    void edit() => openGiftForm(context, editing: Some(view.gift));
    void delete() =>
        showDeleteSheet(context, gift: view.gift, onConfirm: cubit.delete);
    const gap = SizedBox(height: AppSpacing.m);
    return Scaffold(
      backgroundColor: AppColors.violet50,
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          DetailHeader(
            imageUrl: view.gift.imageUrl,
            isLoading: isLoading,
            colors: PersonAvatar
                .palette[view.gift.id.hashCode % PersonAvatar.palette.length],
            onMore: Option.of(
              () => showMoreSheet(context, onEdit: edit, onDelete: delete),
            ).filter((_) => view.canEdit && !state.isDeleting),
          ),
          AppSkeletonizer(
            enabled: isLoading,
            child: SafeArea(
              top: false,
              minimum: const EdgeInsets.fromLTRB(
                AppSpacing.page,
                0,
                AppSpacing.page,
                AppSpacing.l,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  DetailTitleBlock(view: view),
                  const SizedBox(height: AppSpacing.l),
                  ...[
                    Option<Widget>.of(
                      StatusCard(
                        view: view,
                        isPending: state.isPending || isLoading,
                        isLocked: state.isDeleting,
                      ),
                    ).filter((_) => view.status is! DetailHidden),
                    view.gift.url.map<Widget>((url) => LinkCard(url: url)),
                    view.gift.note.map<Widget>(
                      (note) => NoteCard(title: noteTitle(view), note: note),
                    ),
                  ].expand(
                    (card) =>
                        card.match(() => const <Widget>[], (w) => [w, gap]),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  VisibilityLine(view: view),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
