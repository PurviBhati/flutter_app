//market_health_engine.dart
class MarketHealthEngine {
  static int calculateHealth({
    required double nifty,
    required double bankNifty,
    required double sensex,
    required double midcap,
    required double vix,
  }) {
    double score = 50;
    score += nifty * 8;
    score += bankNifty * 10;
    score += sensex * 5;
    score += midcap * 7;

    if (vix < 13) {
      score += 15;
    } else if (vix < 18) {
      score += 5;
    } else if (vix > 25) {
      score -= 25;
    } else if (vix > 20) {
      score -= 15;
    }
    return score.clamp(0, 100).round();
  }

  static String calculateRisk({required int healthScore, required double vix}) {
    if (vix > 25 || healthScore < 40) {
      return "High";
    }
    if (vix > 18 || healthScore < 60) {
      return "Medium";
    }

    return "Low";
  }

  static String calculateConfidence(int healthScore) {
    if (healthScore >= 80) {
      return "High";
    }
    if (healthScore >= 60) {
      return "Medium";
    }
    return "Low";
  }

  static String marketRegime({required int healthScore, required double vix}) {
    if (healthScore > 80 && vix < 15) {
      return "Bullish";
    }
    if (healthScore > 60) {
      return "Cautiously Bullish";
    }
    if (healthScore > 40) {
      return "Neutral";
    }
    return "Risk Off";
  }
}
