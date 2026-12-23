import 'package:flutter/material.dart';
import 'package:memory_gifts/features/gift_given/presentation/gift_given_screen.dart';
import 'package:memory_gifts/features/gift_given/presentation/model/given_gift.dart';

Future<void> openGiftGiven(BuildContext context, GivenGift given) =>
    Navigator.of(context).push(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 350),
        pageBuilder: (_, _, _) => GiftGivenScreen(given: given),
        transitionsBuilder: (_, animation, _, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    );
