import 'package:dice_roller/dice_roller.dart';
import 'package:flutter/material.dart';
import 'centered_text.dart';

class GradientContainer extends StatelessWidget {
  GradientContainer(this.startAlignment, this.endAlignment, {super.key});

  Alignment startAlignment;
  Alignment endAlignment;


  @override
  Widget build(BuildContext context) {
    var activeDiceImage = 'assets/images/dice-2.png';
    void rollDice(){
  print("Dice Rolled!");
  activeDiceImage = 'assets/image/dice-4.png';
}
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color.fromARGB(255, 26, 2, 80),
            Color.fromARGB(255, 9, 1, 24),
          ],
          begin: startAlignment,
          end: endAlignment,
        ),
      ),
      child: Center(
        child: DiceRoller()
      ),
    );
  }
}
