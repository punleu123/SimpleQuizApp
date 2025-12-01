import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: Text("Ronan the Best")),
        body: Padding(
          padding: const EdgeInsets.all(10),
          child: ListView.builder(itemCount: 10, itemBuilder: createItem),
        ),
      ),
    ),
  );
}

Widget createItem(BuildContext context, int index) {
  return Card(
    child: ListTile(
      leading: Icon(Icons.account_circle),
      title: Text('Item $index'),
      subtitle: Text('Subtitle for item $index'),
      trailing: Icon(Icons.arrow_forward),
    ),
  );
}
