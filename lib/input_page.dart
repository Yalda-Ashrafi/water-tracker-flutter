import 'package:flutter/material.dart';
import 'water_calculator.dart'; // Ensure this file exists
import 'result_page.dart';     // Ensure this file exists

class InputPage extends StatefulWidget {
  const InputPage({super.key});

  @override
  _InputPageState createState() => _InputPageState();
}
git add .
class _InputPageState extends State<InputPage> {
  // TODO 1: Variable to store the user's weight
  double weight = 60.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFDEB),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Color(0xFFE8DBB3),
        title: const Padding(
          padding: EdgeInsets.only(left: 10),
          child: Text(
            "Water Calculator",
            style: TextStyle(
              color: Colors.black87,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 40),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: Color(0xFFF7C85C).withOpacity(0.1),
                blurRadius: 20,
                spreadRadius: 5,
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Icon Section
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.blue.withOpacity(0.1),
                ),
                child: const Icon(
                  Icons.water_drop,
                  size: 80,
                  color: Colors.blueAccent,
                ),
              ),

              // Weight Display Section
              Column(
                children: [
                  const Text(
                    "Your Weight",
                    style: TextStyle(fontSize: 18, color: Color(0xFFFFA240)),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      // TODO 2: Show the weight value here
                      Text(
                        weight.toInt().toString(),
                        style: const TextStyle(
                          fontSize: 50,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text(
                        " kg",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              // Slider Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    activeTrackColor: Color(0xFFF7C85C),
                    inactiveTrackColor: Colors.blue.withOpacity(0.2),
                    thumbColor: Color(0xFFF7C85C),
                    overlayColor: Colors.blue.withOpacity(0.1),
                    thumbShape: const RoundSliderThumbShape(
                      enabledThumbRadius: 15.0,
                    ),
                  ),
                  child: Slider(
                    value: weight, // Updated this
                    min: 30.0,
                    max: 150.0,
                    onChanged: (double newValue) {
                      setState(() {
                        weight = newValue; // Updates weight on slide
                      });
                    },
                  ),
                ),
              ),

              // Calculate Button Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFFFDE42),
                    foregroundColor: Colors.white,
                    minimumSize: const Size(double.infinity, 60),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    elevation: 5,
                  ),
                  onPressed: () {
                    // TODO 5: Create WaterCalculator object
                    WaterCalculator calc = WaterCalculator(weight: weight);

                    // TODO 6: Calculate Water
                    int water = calc.calculateWater();

                    // TODO 7: Get Advice
                    String advice = calc.getAdvice(water);

                    // TODO 8: Navigate to ResultPage
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ResultPage(
                          water: water,
                          advice: advice,
                        ),
                      ),
                    );
                  },
                  child: const Text(
                    "CALCULATE",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}