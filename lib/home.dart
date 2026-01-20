import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:google_fonts/google_fonts.dart';
import 'lesson_model.dart';
import 'quiz_data.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isIndonesian = true;
  int lives = 5;
  int streakCount = 0; // STREAK AWAL 0 (MATI)
  bool isReminderOn = false;

  void _toggleLanguage() {
    setState(() => isIndonesian = !isIndonesian);
  }

  void _toggleReminder() {
    setState(() => isReminderOn = !isReminderOn);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isReminderOn ? "Reminder ON 🔔" : "Reminder OFF 🔕",
          style: GoogleFonts.nunito(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF2D3748),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _updateLives(int change) {
    setState(() {
      lives += change;
      if (lives < 0) lives = 0;
    });
  }

  // FUNGSI AKTIFKAN STREAK (Dipanggil saat quiz selesai)
  void _activateStreak() {
    setState(() {
      streakCount++;
    });
    // Efek perayaan kecil di Home
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          "Streak Aktif! Api semangat menyala! 🔥",
          style: GoogleFonts.nunito(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.orange,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      body: Column(
        children: [
          _buildPremiumHeader(),
          Expanded(
            child: AnimationLimiter(
              child: ListView(
                padding: const EdgeInsets.only(top: 20, bottom: 40),
                children: [
                  // CARD TARGET HARIAN (Visual berubah sesuai Streak)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: _buildDailyGoalCard(),
                  ),

                  const SizedBox(height: 30),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Text(
                      isIndonesian ? "Peta Belajar 🗺️" : "Learning Path 🗺️",
                      style: GoogleFonts.nunito(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                        color: const Color(0xFF2D3748),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  ...rawLessonData.asMap().entries.map((entry) {
                    int index = entry.key;
                    var data = entry.value;
                    final lesson = Lesson(
                      title: isIndonesian ? data.titleID : data.titleEN,
                      description: isIndonesian
                          ? data.descriptionID
                          : data.descriptionEN,
                      icon: data.icon,
                      color: Color(data.colorHex),
                      questions: data.questions,
                    );
                    return AnimationConfiguration.staggeredList(
                      position: index,
                      duration: const Duration(milliseconds: 600),
                      child: SlideAnimation(
                        verticalOffset: 50.0,
                        child: FadeInAnimation(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 8,
                            ),
                            child: _buildLessonCard(lesson, index),
                          ),
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPremiumHeader() {
    return Container(
      padding: const EdgeInsets.only(top: 50, left: 24, right: 24, bottom: 30),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildGlassButton(
                isIndonesian ? "🇮🇩 ID" : "🇺🇸 EN",
                _toggleLanguage,
              ),
              _buildGlassButton(
                isReminderOn ? "🔔 ON" : "🔕 OFF",
                _toggleReminder,
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: const CircleAvatar(
                  radius: 28,
                  backgroundColor: Color(0xFFF0F4F8),
                  child: Text("🚀", style: TextStyle(fontSize: 30)),
                ),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Halo, Developer!",
                    style: GoogleFonts.nunito(
                      color: Colors.white70,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "Siap Ngoding?",
                    style: GoogleFonts.nunito(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white.withOpacity(0.3)),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.favorite_rounded,
                      color: Color(0xFFFF4B4B),
                      size: 28,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      "$lives",
                      style: GoogleFonts.nunito(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // WIDGET TARGET HARIAN (LOGIKA STREAK NYALA/MATI)
  Widget _buildDailyGoalCard() {
    // Cek apakah streak aktif (> 0)
    bool isActive = streakCount > 0;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.indigo.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              // Kalau aktif warna orange, kalau mati warna abu
              color: isActive ? const Color(0xFFFFF4E5) : Colors.grey.shade100,
              borderRadius: BorderRadius.circular(16),
            ),
            // Icon berubah warna
            child: Icon(
              Icons.local_fire_department_rounded,
              color: isActive ? Colors.orange : Colors.grey,
              size: 32,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isActive ? "Streak Aktif! 🔥" : "Streak Belum Aktif",
                  style: GoogleFonts.nunito(
                    fontSize: 16,
                    color: const Color(0xFF2D3748),
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 4),
                isActive
                    ? Row(
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: LinearProgressIndicator(
                                value: 1.0, // Penuh karena udah aktif
                                backgroundColor: Colors.grey[200],
                                color: Colors.orange,
                                minHeight: 8,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            "$streakCount Hari",
                            style: GoogleFonts.nunito(
                              fontWeight: FontWeight.w900,
                              color: Colors.orange,
                            ),
                          ),
                        ],
                      )
                    : Text(
                        "Selesaikan 1 Bab untuk menyalakan api!",
                        style: GoogleFonts.nunito(
                          fontSize: 12,
                          color: Colors.grey[500],
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLessonCard(Lesson lesson, int index) {
    return GestureDetector(
      onTap: () {
        if (lives > 0) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => QuizScreen(
                lesson: lesson,
                isIndonesian: isIndonesian,
                currentLives: lives,
                onLifeChanged: _updateLives,
                onComplete:
                    _activateStreak, // <--- KIRIM FUNGSI AKTIVASI KE SINI
              ),
            ),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Nyawa habis!"),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.grey.shade200),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade200,
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  color: lesson.color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: Text(
                    lesson.icon,
                    style: const TextStyle(fontSize: 32),
                  ),
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      lesson.title,
                      style: GoogleFonts.nunito(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: const Color(0xFF2D3748),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      lesson.description,
                      style: GoogleFonts.nunito(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[400],
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        "Level ${index + 1}",
                        style: GoogleFonts.nunito(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey[600],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: lesson.color,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: lesson.color.withOpacity(0.4),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.play_arrow_rounded,
                  color: Colors.white,
                  size: 30,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGlassButton(String text, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.2),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white.withOpacity(0.2)),
        ),
        child: Text(
          text,
          style: GoogleFonts.nunito(
            color: Colors.white,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
    );
  }
}
