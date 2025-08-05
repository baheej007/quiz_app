import 'package:flutter/material.dart';

class StartScreen extends StatelessWidget {
  const StartScreen(this.tswitch,{super.key});
  final void Function() tswitch;
  @override
  Widget build(context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [

          Opacity(
            opacity: 0.9,
            child: Image.asset(
              'assets/images/quiz-logo.png',
               width: 70,
               color: const Color.fromARGB(248, 0, 0, 0),
              ),
          ),
            const SizedBox(height:40),
            Text('Learn flutter the fun way!',
            style: TextStyle(color: const Color.fromARGB(255, 0, 0, 0),fontSize:20,fontWeight:  FontWeight.bold),
            ),
            const SizedBox(height:40),
            OutlinedButton.icon(onPressed:tswitch,style: OutlinedButton.styleFrom(foregroundColor: Colors.white60),icon: Icon(Icons.arrow_right), label: Text('Start Quiz'),)

        ],







      ),
    );
  }
}
