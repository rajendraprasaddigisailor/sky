import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const QuizApp());
}

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quiz Master',
      theme: ThemeData(
        brightness: Brightness.dark,
        textTheme: GoogleFonts.outfitTextTheme(ThemeData.dark().textTheme),
        useMaterial3: true,
      ),
      home: const QuizHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class QuizHomePage extends StatefulWidget {
  const QuizHomePage({super.key});

  @override
  State<QuizHomePage> createState() => _QuizHomePageState();
}

class _QuizHomePageState extends State<QuizHomePage> {
  String screen = 'welcome'; // 'welcome', 'quiz', 'result'
  int currentQuestionIndex = 0;
  int score = 0;
  int? selectedOptionIndex;
  bool? isCorrect;

  final List<Question> questions = [
    Question(
      text: "What is the capital of France?",
      options: ["Paris", "London", "Berlin", "Madrid"],
      answerIndex: 0,
    ),
    Question(
      text: "Which planet is known as the Red Planet?",
      options: ["Venus", "Mars", "Jupiter", "Saturn"],
      answerIndex: 1,
    ),
    Question(
      text: "What is 15 + 28?",
      options: ["41", "43", "45", "33"],
      answerIndex: 1,
    ),
    Question(
      text: "Who painted the Mona Lisa?",
      options: ["Van Gogh", "Picasso", "Da Vinci", "Michelangelo"],
      answerIndex: 2,
    ),
    Question(
      text: "Which of these is NOT a programming language?",
      options: ["Python", "Java", "Snake", "Ruby"],
      answerIndex: 2,
    ),
  ];

  void startQuiz() {
    setState(() {
      screen = 'quiz';
      score = 0;
      currentQuestionIndex = 0;
      selectedOptionIndex = null;
      isCorrect = null;
    });
  }

  void handleAnswerSelection(int index) {
    if (selectedOptionIndex != null) return;

    setState(() {
      selectedOptionIndex = index;
      isCorrect = (index == questions[currentQuestionIndex].answerIndex);
      if (isCorrect!) {
        score++;
      }
    });
  }

  void nextQuestion() {
    setState(() {
      if (currentQuestionIndex < questions.length - 1) {
        currentQuestionIndex++;
        selectedOptionIndex = null;
        isCorrect = null;
      } else {
        screen = 'result';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF0F172A), Color(0xFF1E1B4B)],
          ),
        ),
        child: SafeArea(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 500),
            child: _buildScreenContent(),
          ),
        ),
      ),
    );
  }

  Widget _buildScreenContent() {
    if (screen == 'welcome') {
      return Center(
        key: const ValueKey('welcome'),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildIconContainer(Icons.help_outline, Colors.amber[300]!),
              const SizedBox(height: 32),
              const Text(
                'Quiz Master',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              const SizedBox(height: 12),
              Text(
                'Test your knowledge and challenge your brain!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, color: Colors.blueGrey[200]),
              ),
              const SizedBox(height: 48),
              _buildPrimaryButton('Start Quiz', Icons.arrow_forward, startQuiz),
            ],
          ),
        ),
      );
    } else if (screen == 'quiz') {
      final question = questions[currentQuestionIndex];
      return Padding(
        key: const ValueKey('quiz'),
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            _buildProgressBar(),
            const SizedBox(height: 48),
            Text(
              question.text,
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 40),
            Expanded(
              child: ListView.separated(
                itemCount: question.options.length,
                separatorBuilder: (context, index) => const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  return _buildOptionButton(question.options[index], index);
                },
              ),
            ),
            if (selectedOptionIndex != null)
              _buildNextButton(
                currentQuestionIndex == questions.length - 1 ? "Finish Quiz" : "Next Question",
                nextQuestion,
              ),
          ],
        ),
      );
    } else {
      return Center(
        key: const ValueKey('result'),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildIconContainer(Icons.emoji_events_outlined, Colors.amber[300]!),
              const SizedBox(height: 32),
              const Text(
                'All Finished!',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              const SizedBox(height: 24),
              Text(
                'Your Score',
                style: TextStyle(fontSize: 20, color: Colors.blueGrey[200]),
              ),
              Text(
                '$score / ${questions.length}',
                style: const TextStyle(fontSize: 48, fontWeight: FontWeight.w800, color: Colors.white),
              ),
              Text(
                '${(score / questions.length * 100).round()}% Success',
                style: const TextStyle(fontSize: 18, color: Colors.greenAccent, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 48),
              _buildPrimaryButton('Try Again', Icons.refresh, startQuiz),
            ],
          ),
        ),
      );
    }
  }

  Widget _buildIconContainer(IconData icon, Color color) {
    return Container(
      width: 140,
      height: 140,
      decoration: BoxDecoration(
        color: const Color(0xFF6366F1).withOpacity(0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: 80, color: color),
    );
  }

  Widget _buildProgressBar() {
    double progress = (currentQuestionIndex + 1) / questions.length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Question ${currentQuestionIndex + 1} of ${questions.length}',
          style: TextStyle(color: Colors.blueGrey[200], fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        Container(
          height: 8,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.1),
            borderRadius: BorderRadius.circular(4),
          ),
          child: FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: progress,
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFF6366F1),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildOptionButton(String text, int index) {
    bool isSelected = selectedOptionIndex == index;
    bool isAnswerCorrect = index == questions[currentQuestionIndex].answerIndex;
    
    Color bgColor = Colors.white.withOpacity(0.05);
    Color borderColor = Colors.white.withOpacity(0.1);
    Widget? trailing;

    if (selectedOptionIndex != null) {
      if (isAnswerCorrect) {
        bgColor = Colors.greenAccent.withOpacity(0.1);
        borderColor = Colors.greenAccent;
        trailing = const Icon(Icons.check_circle_outline, color: Colors.greenAccent);
      } else if (isSelected) {
        bgColor = Colors.redAccent.withOpacity(0.1);
        borderColor = Colors.redAccent;
        trailing = const Icon(Icons.highlight_off, color: Colors.redAccent);
      }
    }

    return GestureDetector(
      onTap: () => handleAnswerSelection(index),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: borderColor),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              text,
              style: TextStyle(
                fontSize: 18,
                color: selectedOptionIndex != null && isAnswerCorrect 
                    ? Colors.greenAccent 
                    : (selectedOptionIndex != null && isSelected ? Colors.redAccent : Colors.white),
                fontWeight: isSelected || (selectedOptionIndex != null && isAnswerCorrect) ? FontWeight.bold : FontWeight.normal,
              ),
            ),
            if (trailing != null) trailing,
          ],
        ),
      ),
    );
  }

  Widget _buildPrimaryButton(String text, IconData icon, VoidCallback onPressed) {
    return Container(
      width: double.infinity,
      height: 60,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(colors: [Color(0xFF6366F1), Color(0xFFA855F7)]),
      ),
      child: ElevatedButton.icon(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        icon: Text(text, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
        label: Icon(icon, color: Colors.white),
      ),
    );
  }

  Widget _buildNextButton(String text, VoidCallback onPressed) {
    return Container(
      width: double.infinity,
      height: 60,
      margin: const EdgeInsets.only(top: 24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(colors: [Color(0xFF10B981), Color(0xFF059669)]),
      ),
      child: ElevatedButton.icon(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        icon: Text(text, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
        label: const Icon(Icons.arrow_forward, color: Colors.white),
      ),
    );
  }
}

class Question {
  final String text;
  final List<String> options;
  final int answerIndex;

  Question({required this.text, required this.options, required this.answerIndex});
}
