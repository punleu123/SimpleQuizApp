// ignore_for_file: public_member_api_docs, sort_constructors_first
import "package:flutter/material.dart";

void main() => runApp(
  const MaterialApp(
    home: Scaffold(
      body: Center(child: Discountcard(price: 100, discount: 0.2)),
    ),
  ),
);

class Discountcard extends StatefulWidget {
  const Discountcard({Key? key, required this.price, required this.discount})
    : super(key: key);

  final int price;
  final double discount;

  @override
  State<Discountcard> createState() => _DiscountcardState();
}

class _DiscountcardState extends State<Discountcard> {
  bool isDiscounted = false;

  Color get backgroundColor => isDiscounted ? Colors.green : Colors.red;

  String get lableText => isDiscounted ? "Discount Applied" : "No Discount";

  String get price =>
      isDiscounted
          ? "\$${(widget.price * (1 - widget.discount)).toStringAsFixed(2)}"
          : "\$${widget.price.toStringAsFixed(2)}";

  void toggleDiscount() {}

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            lableText,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            price,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              setState(() {
                isDiscounted = !isDiscounted;
              });
            },
            child: const Text("Toggle Discount"),
          ),
        ],
      ),
    );
  }
}
