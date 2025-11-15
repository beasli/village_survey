import 'config/theme.dart';
import 'package:flutter/material.dart';
import 'screens/splash/splash_screen.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // Create a default TextTheme or customize your own
  final TextTheme _textTheme = Typography.blackMountainView;

  @override
  Widget build(BuildContext context) {
    final materialTheme = MaterialTheme(_textTheme);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GMDCRR',
      theme: materialTheme.light(),
      darkTheme: materialTheme.dark(),
      home: const SplashScreen(),
    );
  }
}

