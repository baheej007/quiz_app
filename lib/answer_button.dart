import 'package:flutter/material.dart';


class AnswerButton extends StatelessWidget {
  const AnswerButton({super.key,required this.answerText, required this.onTap});
  final void Function() onTap;
  final String answerText;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton
    (
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.only(left: 50,right: 50, top: 5,bottom: 5),
        backgroundColor: const Color.fromARGB(250, 22, 11, 37),
        foregroundColor: const Color.fromARGB(255, 255, 251, 251)

      ),
      child: Text(answerText,textAlign: TextAlign.center,style: const TextStyle(fontSize: 12)),
    );
  }
}
