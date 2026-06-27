import 'package:flutter/material.dart';
import 'package:quiz_app/final_screen.dart';
import 'package:quiz_app/quiz_question.dart';

class QuestionsScreen extends StatefulWidget {
  const QuestionsScreen({super.key});

  @override
  State<QuestionsScreen> createState() => _QuestionsScreenState();
}

class _QuestionsScreenState extends State<QuestionsScreen> {
  int currentQuestionIndex=0;
  int marks=0;
  
  void answerQuestion(String selectedAnswer) {
  final currentQuestion = questions[currentQuestionIndex];

  if (selectedAnswer == currentQuestion.correctAns) {
    marks++; // Increase score if answer is correct
  }

  nextQuestion();
}

  void nextQuestion(){
    setState(() {
      currentQuestionIndex++;
      
      if(currentQuestionIndex>questions.length){
        Navigator.of(context).push(MaterialPageRoute(builder: (context)=>ResultScreen(marks:marks)));
      }
    });
  }
  @override
  Widget build(BuildContext context) {
    final currentQuestion = questions[currentQuestionIndex];

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
              currentQuestion.text,
              style: TextStyle(
                fontSize: 24.0,
              ),
              textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10.0,),
              ...currentQuestion.getShuffledAnswers().map((answer) {
                return ElevatedButton(
                  onPressed:()=>answerQuestion(answer),
                  
                  child: Text(answer),);
                 
              },
              ),
            ],
        ),
      ),
    );
  }
}