//import '../models/sector_data.dart';

class SectorHealthEngine {
  static int calculateHealth(double change) {
    double score = 50;
    score += change * 25;
    return score.clamp(0, 100).round();
  }

  static String strength(int health) {
    if (health >= 80) return "Strong";
    if (health >= 60) return "Healthy";
    if (health >= 40) return "Neutral";
    return "Weak";
  }
}
