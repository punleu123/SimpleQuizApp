import "package:flutter/material.dart";

const List<String> franceSeasons = [
  'assets/images/week8/summer-in-french.png',
  'assets/images/week8/autumn-in-french.png',
  'assets/images/week8/spring-in-french.png',
  'assets/images/week8/winter-in-french.png',
];
const List<String> cambodiaSeasons = [
  'assets/images/week8/dry-season-cambodia.png',
  'assets/images/week8/raining-season-cambodia.png',
];
void main() => runApp(
  const MaterialApp(
    home: Scaffold(
      backgroundColor: Colors.amberAccent,
      body: Center(
        child: SeasonCard(
          franceSeasons: franceSeasons,
          cambodiaSeasons: cambodiaSeasons,
        ),
      ),
    ),
  ),
);

class SeasonCard extends StatefulWidget {
  const SeasonCard({
    Key? key,
    required this.franceSeasons,
    required this.cambodiaSeasons,
  }) : super(key: key);

  final List<String> franceSeasons;
  final List<String> cambodiaSeasons;

  @override
  State<SeasonCard> createState() => _SeasonCardState();
}

class _SeasonCardState extends State<SeasonCard> {
  int franceIndex = 0;
  int cambodiaIndex = 0;

  void franceSeason() {
    setState(() {
      franceIndex = (franceIndex + 1) % widget.franceSeasons.length;
    });
  }

  void cambodiaSeason() {
    setState(() {
      cambodiaIndex = (cambodiaIndex + 1) % widget.cambodiaSeasons.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: Colors.white70,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            margin: const EdgeInsets.only(bottom: 20),
            child: const Text(
              'SEASONS AROUND THE WORLD',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildCountryCard(
                country: 'FRANCE',
                imagePath: widget.franceSeasons[franceIndex],
                onTap: franceSeason,
              ),
              const SizedBox(width: 20),
              _buildCountryCard(
                country: 'CAMBODIA',
                imagePath: widget.cambodiaSeasons[cambodiaIndex],
                onTap: cambodiaSeason,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCountryCard({
    required String country,
    required String imagePath,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 150,
        height: 250,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: 150,
              child: Image.asset(imagePath, fit: BoxFit.cover),
            ),
            Expanded(
              child: Container(
                decoration: const BoxDecoration(color: Colors.white),
                child: Center(
                  child: Text(
                    country,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
