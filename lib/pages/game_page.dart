import 'package:material_ui/material_ui.dart';

import '../models/game_model.dart';
import '../widgets/number_box.dart';

class Gamepage extends StatefulWidget {
  const Gamepage({super.key});

  @override
  State<Gamepage> createState() => GamepageState();
}

class GamepageState extends State<Gamepage> {
  final GameModel game = GameModel();

  void pick(int selected, int other) {
    if (game.isOver) return; // no more guesses after 10
    setState(() => game.checkAnswer(selected, other));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 213, 172, 172),
        title: const Text("Pick higher"),
        centerTitle: true,
      ),


      backgroundColor: const Color.fromARGB(255, 231, 210, 210),
      
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
      
        children: [
          Text(
            game.result,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 40),
 
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
  
  
              NumberBox(
                number: game.num1,
                color: const Color.fromARGB(255, 216, 232, 136),
                onTap: () => pick(game.num1, game.num2),
              ),
              NumberBox(
                number: game.num2,
                color: const Color.fromARGB(255, 128, 243, 205),
                onTap: () => pick(game.num2, game.num1),
              ),
            ],
          ),
  
  
        const SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                "Correct: ${game.correct}",
                style: const TextStyle(fontSize: 20),
              ),
              Text(
                "Incorrect: ${game.wrong}",
                style: const TextStyle(fontSize: 20),
              ),
            ],
          ),
          if (game.isOver) ...[
            const SizedBox(height: 30),
            Text(
              game.isWon ? "You won!" : "You lost!",
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => setState(() => game.reset()),
              child: const Text("Play again"),
            ),
          ],
        ],
      ),
    );
  }
}