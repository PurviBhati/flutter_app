class MarketChangeEngine {
  static List<String> compare({
    required int previousHealth,
    required int currentHealth,
  }) {
    List<String> changes = [];
    int diff = currentHealth - previousHealth;
    if (diff >= 10) {
      changes.add("Market conditions improving rapidly");
    }
    if (diff <= 10) {
      changes.add("Market conditions weakening");
    }
    if (diff.abs() < 5) {
      changes.add("Market remains stable");
    }
    return changes;
  }
}
