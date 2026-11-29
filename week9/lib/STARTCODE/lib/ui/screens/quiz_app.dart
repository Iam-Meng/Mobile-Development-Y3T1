import 'package:flutter/material.dart';

import '../../service/quiz_service.dart';
import '../theme/theme.dart';
import 'welcome/welcome_screen.dart';
import 'questions/question_screen.dart';
import 'result/result_screen.dart';

enum QuizScreen { welcome, question, result }

class QuizApp extends StatefulWidget {
  final QuizService quizService;

  const QuizApp({super.key, required this.quizService});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  QuizScreen _screen = QuizScreen.welcome;
  int _questionIndex = 0;

  void onStartPressed() {
    // todo: Navigate to the question screen
    setState(() {
      _questionIndex = 0;
      _screen = QuizScreen.question;
    });
  }

  void onAnswerSelected(String answer) {
    // todo: Navigate to the next question
    final total = widget.quizService.quiz.questions.length;
    final questions = widget.quizService.quiz.questions;

    widget.quizService.setUserAnswer(questions[_questionIndex].id, answer);

    setState(() {
      if (_questionIndex < total - 1) {
        _questionIndex++;
      } else {
        _screen = QuizScreen.result;
      }
    });
  }

  void onReStartPressed() {
    // todo: Navigate to the welcome screen
    widget.quizService.reset();
    setState(() {
      _screen = QuizScreen.welcome;
    });
  }

  Widget _currentScreen() {
    switch (_screen) {
      case QuizScreen.welcome:
        return WelcomeScreen(
          title: widget.quizService.quiz.title,
          onStartPresssed: onStartPressed,
        );
      case QuizScreen.question:
        return QuestionScreen(
          onAnswerSelected: onAnswerSelected,
          question: widget.quizService.quiz.questions[_questionIndex],
        );
      case QuizScreen.result:
        return ResultScreen(
          onReStartPressed: onReStartPressed,
          score: widget.quizService.score,
          total: widget.quizService.quiz.questions.length,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: AppTheme.primaryColor,
        body: Center(
          // Temporary welcome screen !! To be updated
          child: _currentScreen(),
        ),
      ),
    );
  }
}
