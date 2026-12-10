import 'package:flutter/material.dart';

import '../../model/question.dart';
import '../../service/quiz_service.dart';
import '../theme/theme.dart';
import 'questions/question_screen.dart';
import 'result/result_screen.dart';
import 'welcome/welcome_screen.dart';

// The 3 screens of the app
enum QuizScreenState { welcome, question, result }

class QuizApp extends StatefulWidget {
  final QuizService quizService;

  const QuizApp({super.key, required this.quizService});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  // State 1: which screen to show
  QuizScreenState currentScreen = QuizScreenState.welcome;

  // State 2: which question to show
  int currentQuestionIndex = 0;

  void onStartPressed() {
    setState(() {
      currentQuestionIndex = 0;
      currentScreen = QuizScreenState.question;
    });
  }

  void onAnswerSelected(String answer) {
    Question currentQuestion =
        widget.quizService.quiz.questions[currentQuestionIndex];

    // The UI calls the service to record the answer
    widget.quizService.setPlayerAnswer(currentQuestion.id, answer);

    setState(() {
      if (currentQuestionIndex < widget.quizService.totalQuestions - 1) {
        currentQuestionIndex++;
      } else {
        currentScreen = QuizScreenState.result;
      }
    });
  }

  void onReStartPressed() {
    widget.quizService.resetPlayerAnswers();
    setState(() {
      currentQuestionIndex = 0;
      currentScreen = QuizScreenState.welcome;
    });
  }

  Widget buildScreen() {
    switch (currentScreen) {
      case QuizScreenState.welcome:
        return WelcomeScreen(
          title: widget.quizService.quiz.title,
          onStartPresssed: onStartPressed,
        );
      case QuizScreenState.question:
        return QuestionScreen(
          question: widget.quizService.quiz.questions[currentQuestionIndex],
          onAnswerSelected: onAnswerSelected,
        );
      case QuizScreenState.result:
        return ResultScreen(
          score: widget.quizService.score,
          total: widget.quizService.totalQuestions,
          onReStartPressed: onReStartPressed,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: AppTheme.primaryColor,
        body: Center(child: buildScreen()),
      ),
    );
  }
}
