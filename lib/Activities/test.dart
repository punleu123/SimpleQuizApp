import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("HELLO")),
        body: Center(
          child: Column(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(30 as Radius),
                  gradient: LinearGradient(
                    colors: [Colors.lightBlue, Colors.blueAccent],
                  ),
                ),
                width: 200,
                height: 200,
                color: Colors.amber,
                child: Center(
                  child: Text(
                    'HI',
                    style: TextStyle(
                      fontSize: 50,
                      color: Color.fromARGB(255, 52, 7, 255),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class Gradiunbuttom extends StatelessWidget {
  const Gradiunbuttom({super.key});

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
