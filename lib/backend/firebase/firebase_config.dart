import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyA4xJCzPJ8s9PZi_Q64C5PycGwPC8Fx0r8",
            authDomain: "kick-match.firebaseapp.com",
            projectId: "kick-match",
            storageBucket: "kick-match.firebasestorage.app",
            messagingSenderId: "629598864834",
            appId: "1:629598864834:web:d17a2068ba0c791150425b",
            measurementId: "G-1K65X056WX"));
  } else {
    await Firebase.initializeApp();
  }
}
