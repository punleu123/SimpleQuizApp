import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      title: 'My app',
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(255, 255, 201, 224),
          title: const Text("Welcome"),
        ),
        body: Container(
          margin: const EdgeInsets.all(30),
          padding: const EdgeInsets.all(20),
          color: Colors.blue[300],
          child: Container(
            decoration: BoxDecoration(
              image: const DecorationImage(
                image: AssetImage('assets/images/monkey.jpg'),
                fit: BoxFit.cover,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Container(
              child: Row(
                children: [
                  const Center(
                    child: Text(
                      'Hello all CADT Students !',
                      style: TextStyle(
                        color: Color.fromARGB(255, 255, 255, 255),
                        fontSize: 50,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
