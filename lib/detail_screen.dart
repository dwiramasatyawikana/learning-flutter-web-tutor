import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'quiz_data.dart';
import 'lesson_model.dart';

class QuizScreen extends StatefulWidget {
  final Lesson lesson;
  final bool isIndonesian;
  final Function(int) onLifeChanged;
  final VoidCallback onComplete;
  final int currentLives;

  const QuizScreen({
    super.key,
    required this.lesson,
    required this.isIndonesian,
    required this.onLifeChanged,
    required this.onComplete,
    required this.currentLives,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int currentQuestionIndex = 0;
  int? selectedAnswerIndex;
  bool isChecked = false;
  bool isCorrect = false;
  int localLives = 0;

  @override
  void initState() {
    super.initState();
    localLives = widget.currentLives;
  }

  void selectAnswer(int index) {
    if (isChecked) return;
    setState(() {
      selectedAnswerIndex = index;
    });
  }

  void validateAnswer() {
    if (selectedAnswerIndex == null) return;
    setState(() {
      isChecked = true;
      isCorrect =
          selectedAnswerIndex ==
          widget.lesson.questions[currentQuestionIndex].answerIndex;
      if (!isCorrect) {
        localLives--;
        widget.onLifeChanged(-1);
      }
    });

    showModalBottomSheet(
      context: context,
      isDismissible: false,
      enableDrag: false,
      backgroundColor: isCorrect
          ? const Color(0xFFd7ffb8)
          : const Color(0xFFffdfe0),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(24),
          height: 200,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    isCorrect ? Icons.check_circle : Icons.cancel,
                    color: isCorrect
                        ? const Color(0xFF58CC02)
                        : const Color(0xFFFF4B4B),
                    size: 40,
                  ),
                  const SizedBox(width: 12),
                  Text(
                    isCorrect ? "Kerja Bagus!" : "Kurang Tepat",
                    style: GoogleFonts.nunito(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      color: isCorrect
                          ? const Color(0xFF58cc02)
                          : const Color(0xFFea2b2b),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                isCorrect
                    ? "Lanjut ke soal berikutnya!"
                    : "Jawaban: ${widget.lesson.questions[currentQuestionIndex].options[widget.lesson.questions[currentQuestionIndex].answerIndex]}",
                style: GoogleFonts.nunito(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isCorrect
                        ? const Color(0xFF58CC02)
                        : const Color(0xFFFF4B4B),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                    nextQuestion();
                  },
                  child: Text(
                    "LANJUT",
                    style: GoogleFonts.nunito(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void nextQuestion() {
    if (localLives <= 0) {
      _showGameOverDialog();
      return;
    }
    if (currentQuestionIndex < widget.lesson.questions.length - 1) {
      setState(() {
        currentQuestionIndex++;
        isChecked = false;
        selectedAnswerIndex = null;
        isCorrect = false;
      });
    } else {
      widget.onLifeChanged(10);
      widget.onComplete();
      _showSuccessDialog();
    }
  }

  void _showGameOverDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text("Game Over"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text("Unit Selesai!"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text("MANTAP"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final question = widget.lesson.questions[currentQuestionIndex];
    final questionText = widget.isIndonesian
        ? question.textID
        : question.textEN;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close_rounded, color: Colors.grey),
          onPressed: () => Navigator.pop(context),
        ),
        title: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: (currentQuestionIndex + 1) / widget.lesson.questions.length,
            color: widget.lesson.color,
            backgroundColor: Colors.grey.shade200,
            minHeight: 12,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Row(
              children: [
                const Icon(Icons.favorite_rounded, color: Colors.red),
                const SizedBox(width: 6),
                Text(
                  "$localLives",
                  style: GoogleFonts.nunito(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: Colors.red,
                  ),
                ),
              ],
            ),
          ),
        ],
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            Text(
              "Pertanyaan ${currentQuestionIndex + 1} dari ${widget.lesson.questions.length}",
              style: GoogleFonts.nunito(
                color: Colors.grey,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),

            // JUDUL SOAL
            Text(
              questionText,
              style: GoogleFonts.nunito(
                fontSize: 22,
                fontWeight: FontWeight.w900,
                color: const Color(0xFF4B4B4B),
              ),
            ),

            const SizedBox(height: 20),

            // KOTAK KODING (Hanya muncul jika ada codeSnippet)
            if (question.codeSnippet != null)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: const Color(0xFF282C34), // Dark Mode Editor
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade800),
                ),
                child: Text(
                  question.codeSnippet!,
                  style: GoogleFonts.sourceCodePro(
                    color: const Color(0xFFABB2BF),
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

            // LIST OPSI JAWABAN
            Expanded(
              child: ListView.separated(
                itemCount: question.options.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  Color borderColor = Colors.grey.shade200;
                  Color bgColor = Colors.white;
                  Color textColor = const Color(0xFF4B4B4B);

                  if (selectedAnswerIndex == index) {
                    borderColor = const Color(0xFF84D8FF);
                    bgColor = const Color(0xFFDDF4FF);
                    textColor = const Color(0xFF1CB0F6);
                  }
                  if (isChecked) {
                    if (index == question.answerIndex) {
                      borderColor = const Color(0xFF58CC02);
                      bgColor = const Color(0xFFD7FFB8);
                      textColor = const Color(0xFF58CC02);
                    } else if (index == selectedAnswerIndex &&
                        index != question.answerIndex) {
                      borderColor = const Color(0xFFFF4B4B);
                      bgColor = const Color(0xFFFFDFE0);
                      textColor = const Color(0xFFFF4B4B);
                    }
                  }

                  return GestureDetector(
                    onTap: () => selectAnswer(index),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: bgColor,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: borderColor, width: 2),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.shade300,
                            offset: const Offset(0, 4),
                            blurRadius: 0,
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey.shade300),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              String.fromCharCode(65 + index),
                              style: GoogleFonts.nunito(
                                fontWeight: FontWeight.bold,
                                color: Colors.grey,
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Text(
                              question.options[index],
                              style: question.options[index].startsWith("<")
                                  ? GoogleFonts.sourceCodePro(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: textColor,
                                    )
                                  : GoogleFonts.nunito(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: textColor,
                                    ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            if (!isChecked)
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: selectedAnswerIndex != null
                      ? validateAnswer
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: widget.lesson.color,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    disabledBackgroundColor: Colors.grey.shade300,
                  ),
                  child: Text(
                    "PERIKSA",
                    style: GoogleFonts.nunito(
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
