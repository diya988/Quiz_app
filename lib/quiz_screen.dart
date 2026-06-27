import 'package:flutter/material.dart';
import 'package:quiz_app/questions_screen.dart';
class QuizScreen extends StatelessWidget {
  const QuizScreen({super.key});

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
       appBar:  AppBar(
          title: Text('Welcome to TEST YOUR KNOWLEDGE',
             style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                  fontStyle: FontStyle.normal,
             ),
          ),
        ),
        body: Padding(padding:const EdgeInsets.all(16.0),
        child: Column(children: [
           Padding(
             padding: const EdgeInsets.all(8.0),
             child: Text('"You may ExCEl in Love Knowledge But lets Test Your General Knowledge"',
              style: TextStyle(
                fontStyle: FontStyle.italic,
                fontSize: 18.0,
              ),),
           ),
           SizedBox(height: 30.0,),
          Center(child: Text('lets get READY...',
          style: TextStyle(
            fontSize: 20.0,
            fontWeight: FontWeight.bold,
          ),
          )),
          SizedBox(height: 50.0,),
           
              ElevatedButton(
               onPressed: () {
                 // Add your start logic here
                Navigator.of(context).push(MaterialPageRoute(builder: (context){return QuestionsScreen();}));
               },
               style: ElevatedButton.styleFrom(
                 backgroundColor: Colors.blueGrey,
                 padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                 shape: RoundedRectangleBorder(
                   borderRadius: BorderRadius.circular(30),
                 ),
                 elevation: 5,
               ),
               child: Text(
                 'START',
                 style: TextStyle(
                   fontSize: 20,
                   fontWeight: FontWeight.bold,
                   color: Colors.white,
                 ),
               ),
             ),
           
          
          
        ],
        
        ),
        ),
       

    );
    
  }
}