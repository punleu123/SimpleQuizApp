import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("My Hobbies")),
        body: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              HobbiesCard(text: 'Traveling', iconData: Icons.travel_explore),
              HobbiesCard(text: 'Skating', iconData: Icons.skateboarding),
              HobbiesCard(text: 'Diving', iconData: Icons.scuba_diving),
            ],
          ),
        ),
      ),
    );
  }
}

class HobbiesCard extends StatelessWidget {
  final String text;
  final IconData iconData;
  const HobbiesCard({super.key, required this.text, required this.iconData});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsetsDirectional.symmetric(
        horizontal: 0,
        vertical: 10,
      ),
      decoration: BoxDecoration(
        color: Colors.blue,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: EdgeInsets.only(right: 20),
            child: Icon(iconData, color: Colors.white),
          ),
          Text(
            text,
            style: TextStyle(
              color: Colors.white,
              fontSize: 30,
              decoration: TextDecoration.none,
            ),
          ),
        ],
      ),
    );
  }
}
