import 'question.dart';
import 'player_answer.dart';

class Quiz {
  final String title;
  final List<Question> questions;
  final List<PlayerAnswer> playersAnswers = [];

  Quiz({required this.title, required this.questions});
}
