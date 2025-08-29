import 'package:firebase_core/firebase_core.dart';

class FirebaseConfig {
  static const FirebaseOptions android = FirebaseOptions(
    apiKey: "AIzaSyC9yqfFYEHPx5wVztpkbxK9HkqH2sUwMrY",
    appId: "1:123456789012:android:1234567890123456",
    messagingSenderId: "123456789012",
    projectId: "magnum-bank-app",
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: "AIzaSyC9yqfFYEHPx5wVztpkbxK9HkqH2sUwMrY",
    appId: "1:123456789012:ios:1234567890123456",
    messagingSenderId: "123456789012",
    projectId: "magnum-bank-app",
    iosClientId:
        "123456789012-abcdefghijklmnopqrstuvwxyz.apps.googleusercontent.com",
    iosBundleId: "com.magnumbank.app",
  );
}
