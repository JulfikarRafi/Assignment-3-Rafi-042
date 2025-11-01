import 'dart:io';

class Question {
  String questionText;
  List<String> options;
  int correctAnswerIndex;

  Question(this.questionText, this.options, this.correctAnswerIndex);

  bool checkAnswer(int userAnswer) => userAnswer == correctAnswerIndex;
}

class Quiz {
  List<Question> questions;
  int score = 0;

  Quiz(this.questions);

  void start() {
    for (var i = 0; i < questions.length; i++) {
      var q = questions[i];
      print('\nQuestion ${i + 1}: ${q.questionText}');
      for (var j = 0; j < q.options.length; j++) {
        print('${j + 1}. ${q.options[j]}');
      }
      int userChoice = int.parse(stdin.readLineSync()!);
      if (q.checkAnswer(userChoice - 1)) {
        print('Correct!');
        score++;
      } else {
        print('Wrong! The correct answer is ${q.options[q.correctAnswerIndex]}');
      }
    }
    print('\nYour final score: $score/${questions.length}');
  }
}


void main() {
  List<Question> questionList = [
    Question('What is the capital of France?', ['Paris', 'London', 'Berlin', 'Rome'], 0),
    Question('Which language is used in Flutter?', ['Python', 'Dart', 'Java', 'C++'], 1),
    Question('Which planet is known as the Red Planet?', ['Earth', 'Mars', 'Jupiter', 'Venus'], 1),
  ];

  Quiz quiz = Quiz(questionList);
  quiz.start();
}
