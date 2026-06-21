import 'package:flutter/material.dart';
import 'package:prayer_five/prayer.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:prayer_five/splashp.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); //for running in apk

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(MaterialApp(debugShowCheckedModeBanner: false, home: Splashp()));
}
