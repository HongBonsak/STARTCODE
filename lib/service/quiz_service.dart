// import 'package:flutter/semantics.dart';
// import 'package:w9_practice/model/player_answer.dart';

import '../model/question.dart';
import '../model/quiz.dart';
import '../model/player_answer.dart';

class QuizService {
  late Quiz quiz;

  QuizService() {
    _createQuestion();
  }

  void _createQuestion() {
    Question q1 = const Question(
      id: "q1",
      title: "Who is the best teacher?",
      possibleAnswers: ["ronan", "hongly", 'leangsiv'],
      goodAnswer: 'ronan',
    );
    Question q2 = const Question(
      id: "q2",
      title: "Which color is the best?",
      possibleAnswers: ["blue", "red", 'green'],
      goodAnswer: 'red',
    );

    List<Question> myQuestions = [q1, q2];
    quiz = Quiz(title: "Crazy Quizz", questions: myQuestions);
  }

  int get totalQuestion => quiz.questions.length;

  void setPlayerAnswer(String questionId, String answer) {
    quiz.playersAnswers.add(PlayerAnswer(questionId: questionId, answer: answer));
  }

  int get score {
    int score = 0;
    for (PlayerAnswer playerAnswer in quiz.playersAnswers) {
      for (Question question in quiz.questions) {
        if (question.id == playerAnswer.questionId &&
            question.goodAnswer == playerAnswer.answer) {
          score++;
        }
      }
    }
    return score;
  }

  void resetPlayerAnswer(){
    quiz.playersAnswers.clear();
  }


}
