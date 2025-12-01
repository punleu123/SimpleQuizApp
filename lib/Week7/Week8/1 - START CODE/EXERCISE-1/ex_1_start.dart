import 'package:flutter/material.dart';

List<String> colors = ["red", "blue", "green"];

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(10),
          child: ListView(
            children: [
              Label("Method 1: Loop in Array", bold: true),
              // TODO
              for (String color in colors) Text(color),
              Label("Method 2: Map", bold: true),
              // TODO
              ...colors.map((color) => Text(color)).toList(),
              Label("Method 23: Dedicated Function", bold: true),
              // TODO
              ...buildColorWidgets(colors),
            ],
          ),
        ),
      ),
    ),
  );
}

class Label extends StatelessWidget {
  const Label(this.text, {super.key, this.bold = false});

  final bool bold;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontWeight: (bold ? FontWeight.bold : FontWeight.normal),
      ),
    );
  }
}

List<Widget> buildColorWidgets(List<String> colors) {
  return colors.map((color) => Text(color)).toList();
}
