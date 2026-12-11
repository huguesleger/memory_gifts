import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:memory_gifts/core/firebase/cloud_function.dart';

const bool useFirebaseEmulators = bool.fromEnvironment('USE_EMULATORS');
const String _hostOverride = String.fromEnvironment('EMULATOR_HOST');

String get _host => _hostOverride.isNotEmpty
    ? _hostOverride
    : Platform.isAndroid
        ? '10.0.2.2'
        : '127.0.0.1';

Future<void> connectFirebaseEmulators() async {
  FirebaseFirestore.instance.useFirestoreEmulator(_host, 8080);
  FirebaseStorage.instance.useStorageEmulator(_host, 9199);
  FirebaseFunctions.instanceFor(region: CloudFunction.region)
      .useFunctionsEmulator(_host, 5001);
  await FirebaseAuth.instance.useAuthEmulator(_host, 9099);
}
