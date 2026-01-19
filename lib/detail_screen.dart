import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';

// --- PENTING: Class Lesson kita taruh disini biar bisa dibaca home.dart ---
class Lesson {
  final String id;
  final String title;
  final String description;
  final String icon;
  final Color color;
  final String content;

  Lesson({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.content,
  });
}

class DetailScreen extends StatelessWidget {
  final Lesson lesson;

  const DetailScreen({super.key, required this.lesson});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Kertas putih bersih
      // --- APP BAR CLEAN ---
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text(
          lesson.title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF1E293B),
            fontSize: 18,
          ),
        ),
        leading: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(12),
          ),
          child: IconButton(
            icon: const Icon(
              Icons.arrow_back_ios_new,
              color: Colors.black87,
              size: 18,
            ),
            onPressed: () => Navigator.pop(context),
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            // --- BANNER IKON BESAR ---
            Container(
              margin: const EdgeInsets.all(24),
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: lesson.color.withOpacity(
                  0.15,
                ), // Warna pastel sesuai ikon
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  Text(lesson.icon, style: const TextStyle(fontSize: 60)),
                  const SizedBox(height: 16),
                  Text(
                    lesson.description,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[700],
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),

            // --- ISI MATERI (MARKDOWN) ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: MarkdownBody(
                data: lesson.content,
                styleSheet: MarkdownStyleSheet(
                  // Judul Besar (H1)
                  h1: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF1E293B),
                    height: 1.5,
                  ),
                  // Sub-judul (H2)
                  h2: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF334155),
                    height: 2.0,
                  ),
                  // Paragraf biasa
                  p: const TextStyle(
                    fontSize: 16,
                    height: 1.7,
                    color: Color(0xFF475569),
                  ),

                  // Style untuk codingan inline (satu kata)
                  code: TextStyle(
                    backgroundColor: Colors.grey[200],
                    color: Colors.indigo[700],
                    fontFamily: 'monospace',
                  ),

                  // Style untuk blok codingan (kotak besar) - VERSI AMAN TANPA ERROR
                  codeblockDecoration: BoxDecoration(
                    color: const Color(
                      0xFF1E293B,
                    ), // Background Gelap ala VS Code
                    borderRadius: BorderRadius.circular(16),
                  ),
                  codeblockPadding: const EdgeInsets.all(20),
                ),
              ),
            ),
            const SizedBox(height: 50), // Jarak aman di bawah
          ],
        ),
      ),
    );
  }
}
