import '../models/market_index.dart';

class IndexHealthEngine {
  static int calculate(MarketIndex index) {
    double score = 50;

    score += index.change * 20;
    if (index.vix < 15) {
      score += 15;
    } else if (index.vix < 20) {
      score += 5;
    } else {
      score -= 15;
    }
    return score.clamp(0, 100).round();
  }
}
