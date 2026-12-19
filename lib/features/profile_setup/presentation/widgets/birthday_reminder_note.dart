import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/widgets/setup/setup_note.dart';

class BirthdayReminderNote extends StatelessWidget {
  const BirthdayReminderNote({super.key});

  @override
  Widget build(BuildContext context) =>
      SetupNote(icon: LucideIcons.bell, text: t.profileSetup.reminder);
}
