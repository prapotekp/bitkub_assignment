import 'package:bitkub_assignment/core/services/session_manager.dart';
import 'package:bitkub_assignment/features/home/home_screen.dart';
import 'package:bitkub_assignment/features/sign_in/sign_in_screen.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final isLoggedIn = await SessionManager().isLoggedIn();
  runApp(MyApp(isLoggedIn: isLoggedIn));
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;
  const MyApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Auth Demo",
      theme: ThemeData(primarySwatch: Colors.blue),
      home: isLoggedIn ? const HomeScreen() : const SignInScreen(),
    );
  }
}
