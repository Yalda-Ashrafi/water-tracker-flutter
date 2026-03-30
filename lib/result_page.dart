import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  final int water;
  final String advice;

  const ResultPage({
    super.key,
    required this.water,
    required this.advice,
  });

  @override
  Widget build(BuildContext context) {
    // Calculate number of glasses (1 glass = 250 ml)
    int glasses = (water / 250).ceil();

    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFE6CFA9),
              Color(0xFFE7D283),
            ],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.local_drink_rounded,
              size: 100,
              color: Colors.lightBlue,
            ),

            const SizedBox(height: 20),

            // Water amount
            Text(
              "$water ml",
              style: const TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Color(0xFF854836),
              ),
            ),

            const SizedBox(height: 10),

            // Glass count
            Text(
              "$glasses glasses",
              style: const TextStyle(
                fontSize: 20,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 20),


            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Text(
                advice,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  color: Color(0xFF7B4019),
                ),
              ),
            ),

            const SizedBox(height: 40),

            // Recalculate button
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: const Icon(Icons.refresh),
              label: const Text("RECALCULATE"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFFD39D55),
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 15,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}