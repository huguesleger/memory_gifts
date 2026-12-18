import 'package:flutter/material.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/widgets/setup/setup_note.dart';

class BirthdayReminderNote extends StatelessWidget {
  const BirthdayReminderNote({super.key});

  @override
  Widget build(BuildContext context) => SetupNote(
    icon: Icons.notifications_none_rounded,
    text: t.profileSetup.reminder,
  );
}
