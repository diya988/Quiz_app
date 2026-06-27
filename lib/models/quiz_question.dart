class QuizQuestion {
  const QuizQuestion(this.text, this.answers,{required this.correctAns});

  final String text;
  final List<String> answers;
  final String correctAns;

  List<String> getShuffledAnswers() {
    final shuffledList = List.of(answers);
    shuffledList.shuffle();
    return shuffledList;
  }
}// TODO Implement this library.