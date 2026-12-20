import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/widgets/loader/app_loader.dart';

Widget _button({required bool isLoading}) => MaterialApp(
  home: Scaffold(
    body: AppButton.primary(
      label: 'Enregistrer',
      onPressed: Some(() {}),
      isLoading: isLoading,
    ),
  ),
);

void main() {
  testWidgets('a loading button covers the screen with the dots loader', (
    tester,
  ) async {
    await tester.pumpWidget(_button(isLoading: true));
    await tester.pump();
    expect(find.byType(AppLoader), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);
  });

  testWidgets('the loader goes away when loading ends', (tester) async {
    await tester.pumpWidget(_button(isLoading: true));
    await tester.pump();
    await tester.pumpWidget(_button(isLoading: false));
    await tester.pump();
    expect(find.byType(AppLoader), findsNothing);
  });
}
