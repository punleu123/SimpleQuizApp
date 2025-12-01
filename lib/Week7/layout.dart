import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(debugShowCheckedModeBanner: false, home: QuizLayout()),
  );
}

class QuizLayout extends StatelessWidget {
  const QuizLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            height: 100,
            color: Colors.blue,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const SizedBox(width: 50), // left margin
                    Container(width: 100, color: Colors.greenAccent),
                  ],
                ),
                Row(
                  children: [
                    Container(width: 100, color: Colors.yellowAccent),
                    const SizedBox(width: 50),
                  ],
                ),
              ],
            ),
          ),

          Expanded(
            child: Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Container(
                    color: Colors.green,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                      children: [
                        Container(width: 60, height: 60, color: Colors.white),
                        Container(width: 60, height: 60, color: Colors.white),
                        Container(width: 60, height: 60, color: Colors.white),
                      ],
                    ),
                  ),
                ),

                const SizedBox(width: 10), // space between panels
                Expanded(flex: 3, child: Container(color: Colors.orange)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
