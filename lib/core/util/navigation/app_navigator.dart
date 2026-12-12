import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';

final appNavigatorKey = GlobalKey<NavigatorState>();

void popToRoot() => Option.fromNullable(appNavigatorKey.currentState)
    .map((navigator) => navigator.popUntil((route) => route.isFirst));

Future<void> pushPage(BuildContext context, Widget page) =>
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page));

Future<void> replacePage(BuildContext context, Widget page) =>
    Navigator.of(context)
        .pushReplacement(MaterialPageRoute<void>(builder: (_) => page));
