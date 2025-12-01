import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        body: Container(
          padding: EdgeInsets.all(50),
          margin: EdgeInsets.all(40),
          child: Column(
            children: [
              CustomCard.color(text: 'OOP', color: Colors.blue[100]!),
              CustomCard.color(text: 'DART', color: Colors.blue[300]!),

              CustomCard.gradient(
                text: 'FLUTTER',
                beginColor: Colors.blue[300]!,
                endColor: Colors.blue[600]!,
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class CustomCard extends StatelessWidget {
  final String text;
  final Color? color;
  final bool useGradient;
  final Color? beginColor;
  final Color? endColor;

  const CustomCard.internal({
    super.key,
    required this.text,
    this.color,
    this.useGradient = false,
    this.beginColor,
    this.endColor,
  });

  const CustomCard.color({Key? key, required String text, required Color color})
    : this.internal(key: key, text: text, color: color, useGradient: false);

  const CustomCard.gradient({
    Key? key,
    required String text,
    required Color beginColor,
    required Color endColor,
  }) : this.internal(
         key: key,
         text: text,
         useGradient: true,
         beginColor: beginColor,
         endColor: endColor,
       );

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        color: useGradient ? null : color,
        gradient:
            useGradient
                ? LinearGradient(colors: [beginColor!, endColor!])
                : null,
      ),
      margin: EdgeInsets.symmetric(vertical: 20),
      child: Center(
        child: Text(text, style: TextStyle(fontSize: 40, color: Colors.white)),
      ),
    );
  }
}
