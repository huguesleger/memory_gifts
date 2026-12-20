import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:memory_gifts/app.dart';
import 'package:memory_gifts/core/firebase/firebase_emulators.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/firebase_options.dart';

Future<void> main() async {
  FlutterNativeSplash.preserve(
    widgetsBinding: WidgetsFlutterBinding.ensureInitialized(),
  );
  LocaleSettings.useDeviceLocale();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  if (useFirebaseEmulators) await connectFirebaseEmulators();
  runApp(TranslationProvider(child: const MyApp()));
}
