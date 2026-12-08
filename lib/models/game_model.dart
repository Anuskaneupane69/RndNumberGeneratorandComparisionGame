import 'dart:math';

class GameModel {
  int num1 = 0;
  int num2 = 0;
  int correct = 0;
  int wrong = 0;
  String result = "Pick the higher number!";

  GameModel() {
    newNumbers();
  }

  // A round ends after 10 guesses; 8 or more correct wins.
  bool get isOver => correct + wrong >= 10;
  bool get isWon => correct > 7;

  void reset() {
    correct = 0;
    wrong = 0;
    result = "Pick the higher number!";
    newNumbers();
  }

  void newNumbers() {
    num1 = Random().nextInt(100) + 1;
    do {
      num2 = Random().nextInt(100) + 1;
    } while (num2 == num1); // never two equal numbers
  }

  void checkAnswer(int selected, int other) {
    if (selected > other) {
      result = "You are right!";
      correct++;
    } else {
      result = "You are wrong!";
      wrong++;
    }
    newNumbers();
  }
}