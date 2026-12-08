// import 'dart:math';

// import 'package:flutter/widgets.dart';
// import 'package:material_ui/material_ui.dart';

// class Gamepage extends StatefulWidget {
//   const Gamepage({super.key});

//   @override
//   State<Gamepage> createState() => GamepageState();
// }

// class GamepageState extends State<Gamepage> {
  
//   int num1 = Random().nextInt(100) + 1;
//   int num2 = Random().nextInt(100) + 1;

//   String result = "Pick the higher number!";

//   void checkAnswer(int selectedNumber, int otherNumber) {

//     setState(() {
//       if (selectedNumber > otherNumber) {
//         result = "You are right!";
//       } else {
//         result = "You are wrong!";
//       }
//     });

//   }

//   void newGame() {
//     setState(() {
//       num1 = Random().nextInt(100) + 1;
//       num2 = Random().nextInt(100) + 1;

//       result = "Pick the higher number!";
//     });
//     }


//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: const Color.fromARGB(255, 213, 172, 172),
//         title: const Text("Pick higher"),
//         centerTitle: true,
//       ),
//       body: Container(

    

//         color: const Color.fromARGB(255, 231, 210, 210),
//         width: double.infinity,
//         height: double.infinity,

//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//               mainAxisAlignment: MainAxisAlignment.center,  

//           children: [
            

//             Text(
//               result,
//               style: const TextStyle(
//                 fontSize: 24,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),

//             const SizedBox(height: 40),
            
//              Row(

//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,    
//             children: [
//               InkWell(
//             onTap: () {
//               checkAnswer(num1, num2);
//               print("LG box clicked");
//                },
//               child:Container(
//                 height: 150,
//                 width: 150,
//                  decoration: BoxDecoration(
//             color: const Color.fromARGB(255, 216, 232, 136),
//             border: Border.all(
//               color: Colors.black,
//               width: 2
//             ),
//             borderRadius: BorderRadius.circular(20),
//                  ),
//               ),
//               ),
              
//                InkWell(
//             onTap: () {
//               checkAnswer(num2, num1);
//               print("DG box clicked");
//             },
          
//                child: Container(
//                 height: 150,
//                 width: 150,
//                     decoration: BoxDecoration(
//             color: const Color.fromARGB(255, 128, 243, 205),
//             border: Border.all(
//               color: Colors.black,
//               width: 2,
//             ),
//             borderRadius: BorderRadius.circular(15),
//                  ),
//               ),
              
//                ),
//             ],    
//           ),
//         ],),
//       ),

      
//     );
//   }
// }