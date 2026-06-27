import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  final int marks;
  const ResultScreen({super.key, required this.marks});

  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
              title: Text('Lets analyze your marks'),
      ),
      body:Center(
      child:Text('your marks is:$marks',style: TextStyle(
        fontSize: 24.0,
        fontStyle: FontStyle.italic,
      ),),
      )
    );
  }
}