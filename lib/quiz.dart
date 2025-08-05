import 'package:flutter/material.dart';
import 'package:quiz_app/question_screen.dart';
import 'start_screen.dart';
import 'package:quiz_app/data/questions.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});
  @override
  State<Quiz> createState() {
    return _QuizState();
  }
}

class _QuizState extends State<Quiz> {
  final List<String> selectedAnswers =[];
  var activeScreen = 'start-screen';

  void switchScreen() {
    setState(() {
      activeScreen = 'question-screen';
    });
  }
  void chooseAnswer(String answer){
    selectedAnswers.add(answer);
    if (selectedAnswers.length==questions.length){
      setState(() {
        activeScreen = 'start-screen';
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    Widget screenWidget= StartScreen(switchScreen);
    if (activeScreen == 'question-screen'){
    screenWidget = QuestionScreen(onSelectAnswer: chooseAnswer);
    }



    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: Colors.black, width: 3),
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, 135, 4, 4),
                Color.fromARGB(255, 64, 12, 123),
                Color.fromARGB(255, 128, 60, 205),
                Color.fromARGB(255, 83, 56, 180),
                Color.fromARGB(255, 27, 25, 29),
                Color.fromARGB(255, 0, 0, 0),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: screenWidget,
        ),
      ),
    );
  }
}
