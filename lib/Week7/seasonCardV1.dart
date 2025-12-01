import "package:flutter/material.dart";

void main() => runApp(
  const MaterialApp(
    home: Scaffold(
      body: Center(
        child: SeasonCard(
          franceSeasons: [
            'assets/images/week8/summer-in-french.png',
            'assets/images/week8/spring-in-french.png',
            'assets/images/week8/summer-in-french.png',
            'assets/images/week8/autumn-in-french.png',
          ],
          cambodiaSeasons: [
            'assets/images/week8/dry-season-cambodia.png',
            'assets/images/week8/raining-season-cambodia.png',
          ],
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

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey, width: 2),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // France Card
          GestureDetector(
            onTap: () {
              setState(() {
                franceIndex = (franceIndex + 1) % widget.franceSeasons.length;
              });
            },
            child: Container(
              width: 150,
              height: 250,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey, width: 1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    height: 150,
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(8),
                        topRight: Radius.circular(8),
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(8),
                        topRight: Radius.circular(8),
                      ),
                      child: Image.asset(
                        widget.franceSeasons[franceIndex],
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: Colors.grey[300],
                            child: const Center(child: Text('Image not found')),
                          );
                        },
                      ),
                    ),
                  ),
                  Container(height: 1, color: Colors.grey),
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(8),
                          bottomRight: Radius.circular(8),
                        ),
                      ),
                      child: const Center(
                        child: Text(
                          'FRANCE',
                          style: TextStyle(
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
          ),
          const SizedBox(width: 20),
          // Cambodia Card
          GestureDetector(
            onTap: () {
              setState(() {
                cambodiaIndex =
                    (cambodiaIndex + 1) % widget.cambodiaSeasons.length;
              });
            },
            child: Container(
              width: 150,
              height: 250,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.red, width: 3),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    height: 150,
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(8),
                        topRight: Radius.circular(8),
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(8),
                        topRight: Radius.circular(8),
                      ),
                      child: Image.asset(
                        widget.cambodiaSeasons[cambodiaIndex],
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: Colors.grey[300],
                            child: const Center(child: Text('Image not found')),
                          );
                        },
                      ),
                    ),
                  ),
                  Container(height: 1, color: Colors.grey),
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(8),
                          bottomRight: Radius.circular(8),
                        ),
                      ),
                      child: const Center(
                        child: Text(
                          'CAMBODIA',
                          style: TextStyle(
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
          ),
        ],
      ),
    );
  }
}
