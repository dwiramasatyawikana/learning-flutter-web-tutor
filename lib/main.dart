import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'splash_screen.dart'; // <--- IMPORT INI JANGAN LUPA

void main() {
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness:
          Brightness.light, // Ubah jadi light biar kelihatan di bg gelap
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Web Tutor Quiz',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4F46E5)),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF0F4F8),
        fontFamily: 'Roboto',
      ),
      // GANTI PINTU MASUK KE SPLASH SCREEN
      home: const SplashScreen(),
    );
  }
}
