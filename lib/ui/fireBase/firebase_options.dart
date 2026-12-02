import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (defaultTargetPlatform == TargetPlatform.android) {
      return android;
    }
    throw UnsupportedError(
      'DefaultFirebaseOptions are not supported for this platform.',
    );
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: "AIzaSyBNmlvrAwPwPJUuHX-nAa3Yen_zFSja8Tk",
    appId: "1:394702293875:android:7eee4b4f54171bafdd9306",
    messagingSenderId: "394702293875",
    projectId: "movies-app-99641",
    storageBucket: "movies-app-99641.firebasestorage.app",
  );
}