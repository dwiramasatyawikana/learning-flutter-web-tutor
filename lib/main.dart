import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Library untuk atur status bar
import 'home.dart';

void main() {
  // Bikin status bar (ikon sinyal/batre) transparan biar layar terlihat luas & modern
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark, // Ikon warna gelap
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner:
          false, // Menghilangkan pita "DEBUG" di pojok kanan atas
      title: 'Web Tutor',

      // --- KONFIGURASI TEMA BARU ---
      theme: ThemeData(
        // Kita pakai warna "Indigo Modern" (Hex: 0xFF4F46E5)
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF4F46E5),
          primary: const Color(0xFF4F46E5),
        ),

        // Background kita set jadi "Putih Tulang" (Soft Grey)
        // Kode 0xFFF8FAFC ini lebih enak di mata dibanding putih 0xFFFFFFFF
        scaffoldBackgroundColor: const Color(0xFFF8FAFC),

        useMaterial3: true, // Pakai desain material terbaru
        fontFamily: 'Roboto', // Font standar yang bersih
      ),

      home: const HomeScreen(),
    );
  }
}
