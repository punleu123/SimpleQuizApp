import 'dart:math';
import 'package:flutter/material.dart';

const String diceImage1 = 'assets/images/week7/dice-1.png';
const String diceImage2 = 'assets/images/week7/dice-2.png';
const String diceImage3 = 'assets/images/week7/dice-3.png';
const String diceImage4 = 'assets/images/week7/dice-4.png';
const String diceImage5 = 'assets/images/week7/dice-5.png';
const String diceImage6 = 'assets/images/week7/dice-6.png';

class DiceRoller extends StatefulWidget {
  const DiceRoller({super.key});

  @override
  State<DiceRoller> createState() => DiceRollerState();
}

class DiceRollerState extends State<DiceRoller> {
  String activeDiceImage = diceImage2;

  void rollDice() {
    final random = Random();
    final diceRoll = random.nextInt(6) + 1;

    setState(() {
      activeDiceImage = 'assets/images/week7/dice-$diceRoll.png';
    });
  }

  @override
  Widget build(context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: rollDice,
          child: Image.asset(activeDiceImage, width: 200),
        ),
        const SizedBox(height: 20),
        GestureDetector(
          onTap: rollDice,
          child: TextButton(
            style: TextButton.styleFrom(
              foregroundColor: Colors.white,
              textStyle: const TextStyle(fontSize: 28),
            ),
            onPressed: rollDice,
            child: const Text('Roll Dice'),
          ),
        ),
      ],
    );
  }
}

void main() => runApp(
  const MaterialApp(
    home: Scaffold(
      backgroundColor: Colors.deepPurple,
      body: Center(child: DiceRoller()),
    ),
  ),
);
