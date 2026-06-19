import '../data/market_indices.dart';
import '../models/index_report.dart';
import 'index_health_engine.dart';

class MarketScanner {
  static const Map<String, double> _prices = {
    'Nifty 50': 22450.30,
    'Bank Nifty': 48210.55,
    'SENSEX': 73847.15,
    'Midcap': 46320.80,
    'Fin Nifty': 21540.60,
  };

  static const Map<String, double> _changes = {
    'Nifty 50': 0.84,
    'Bank Nifty': 1.21,
    'SENSEX': 0.73,
    'Midcap': 0.42,
    'Fin Nifty': 0.95,
  };

  static String _riskFromHealth(int health) {
    if (health >= 75) return 'Low';
    if (health >= 50) return 'Moderate';
    return 'High';
  }

  static List<IndexReport> scan() {
    return marketIndices.map((index) {
      final health = IndexHealthEngine.calculate(index);
      return IndexReport(
        name: index.name,
        healthScore: health,
        currentPrice: _prices[index.name] ?? 0.0,
        percentageChange: _changes[index.name] ?? 0.0,
        riskLevel: _riskFromHealth(health),
      );
    }).toList();
  }
}
