import 'package:flutter/material.dart';
import 'package:quiz_app/answer_button.dart';
import 'package:quiz_app/data/questions.dart';
import 'package:google_fonts/google_fonts.dart';

class QuestionScreen extends StatefulWidget {
  const QuestionScreen({super.key,required this.onSelectAnswer});
  final void Function(String answer) onSelectAnswer; 
  @override
  State<QuestionScreen> createState() {
    return _QuestionScreenState();
  }
}

class _QuestionScreenState extends State<QuestionScreen>{
  var currentQuestionindex=0;

  void answerQuestion(String selectedAnswers){
    widget.onSelectAnswer('...');

    setState(() {currentQuestionindex++;}
      
      );

  }

  @override
  Widget build(BuildContext context){
    final currentQuestion = questions[currentQuestionindex];
    return Center(
      child: SizedBox(width: double.infinity,
        
        child: Container(
          margin: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
            
            Text(currentQuestion.text ,style: GoogleFonts.lato(fontSize: 20,fontWeight: FontWeight.bold,color: const Color.fromARGB(255, 255, 255, 255)),textAlign: TextAlign.center ),
            
            SizedBox(height: 40),
            
            ...currentQuestion.shuffleanswers().map((answer){
              return AnswerButton(answerText: answer,onTap:(){
                answerQuestion(answer);
              });
            })
           
            
          
          
          ],),
        ),
      ),
    );
  }


}