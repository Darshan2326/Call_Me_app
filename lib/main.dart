import 'package:call_me_app_try_1/Screens/on_bordidng_screen.dart';
import 'package:call_me_app_try_1/homepage.dart';
import 'package:call_me_app_try_1/main%20flow/BottomNavScreen.dart';
import 'package:call_me_app_try_1/registration/verify_your_identity.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Call Me',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: VerifyIdentityScreen(),
    );
  }
}
