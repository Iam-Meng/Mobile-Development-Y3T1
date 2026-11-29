import 'question.dart';
import 'user_answer.dart';

class Quiz {
  final String title;
  final List<Question> questions;
  final List<UserAnswer> userAnswers = [];

  Quiz({required this.title, required this.questions});
}
