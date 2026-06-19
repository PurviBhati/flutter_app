class IndexReport {
  final String name;
  final int healthScore;
  final double currentPrice;
  final String riskLevel;
  final double percentageChange;
  const IndexReport({
    required this.name,
    required this.healthScore,
    required this.currentPrice,
    required this.percentageChange,
    required this.riskLevel,
  });
}
