import 'package:flutter/material.dart';
import 'quiz_data.dart'; // Import data yang baru dibuat

class Lesson {
  final String title;
  final String description;
  final String icon;
  final Color color;
  final List<Question> questions; // Sekarang pake class Question dari quiz_data

  Lesson({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.questions,
  });
}
