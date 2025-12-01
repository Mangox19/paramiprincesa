// File generated manually for Flutter Firebase initialization.
// Project: bebidas-70927

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError(
        'La configuración web no fue proporcionada.',
      );
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
      case TargetPlatform.macOS:
      case TargetPlatform.windows:
      case TargetPlatform.linux:
        throw UnsupportedError(
          'Este proyecto solo tiene configuración para Android.',
        );
      default:
        throw UnsupportedError(
          'Plataforma no soportada.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyAv8Mzz8ncTvPfz0qc0xLXt1LgaLXARyb4',
    appId: '1:517752731140:android:8159b87255248987702751',
    messagingSenderId: '517752731140',
    projectId: 'bebidas-70927',
    storageBucket: 'bebidas-70927.firebasestorage.app',
  );
}