class WaterCalculator {
  final double weight;

  WaterCalculator({required this.weight});

  // Calculate daily water intake (ml)
  int calculateWater() {
    return (weight * 35).toInt();
  }

  // Provide hydration advice
  String getAdvice(int water) {
    if (water > 2500) {
      return "Excellent! You're well hydrated 💧";
    } else if (water >= 2000) {
      return "Good job! Keep maintaining your hydration 👍";
    } else {
      return "You should drink more water 🚰";
    }
  }
}