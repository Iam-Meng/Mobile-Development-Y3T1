import '../model/question.dart';
import '../model/quiz.dart';
import '../model/user_answer.dart';

class QuizService {
  late Quiz quiz;

  QuizService() {
    _createQuestion();
  }

  void setUserAnswer(String questionId, String answer) {
    quiz.userAnswers.add(UserAnswer(questionId: questionId, answer: answer));
  }

  int get score {
    int count = 0;
    for (final ua in quiz.userAnswers) {
      final question = quiz.questions.firstWhere((q) => q.id == ua.questionId);
      if (question.goodAnswer == ua.answer) {
        count++;
      }
    }
    return count;
  }

  void reset() {
    quiz.userAnswers.clear();
  }

  void _createQuestion() {
    Question q1 = const Question(
      id: 'q1',
      title: "Who is the best teacher?",
      possibleAnswers: ["ronan", "hongly", 'leangsiv'],
      goodAnswer: 'ronan',
    );
    Question q2 = const Question(
      id: 'q2',
      title: "Which color is the best?",
      possibleAnswers: ["blue", "red", 'green'],
      goodAnswer: 'red',
    );

    List<Question> myQuestions = [q1, q2];
    quiz = Quiz(title: "Crazy Quizz", questions: myQuestions);
  }
}
