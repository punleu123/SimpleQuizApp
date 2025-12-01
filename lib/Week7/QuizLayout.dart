import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,

      home: Scaffold(
        body: Column(
          children: [
            Container(
              height: 40,
              color: Colors.blue,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const SizedBox(width: 50),
                      Container(width: 100, color: Colors.yellow),
                    ],
                  ),
                  Row(
                    children: [
                      Container(width: 100, color: Colors.yellow),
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

                  const SizedBox(width: 10),
                  Expanded(flex: 3, child: Container(color: Colors.orange)),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
