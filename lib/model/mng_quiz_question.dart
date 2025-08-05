class QuizQuestion {
  const QuizQuestion(this.text,this.answers);

  final String text;
  final List<String> answers;
  
  List<String> shuffleanswers(){
    final shuffledanswersl = List.of(answers);
    shuffledanswersl.shuffle();
    return shuffledanswersl;

  }
    
}