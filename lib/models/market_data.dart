class MarketData {
  final double niftyChange;
  final double bankNiftyChange;
  final double sensexChange;
  final double midcapChange;
  final double vix;

  const MarketData({
    required this.niftyChange,
    required this.bankNiftyChange,
    required this.sensexChange,
    required this.midcapChange,
    required this.vix,
  });
}
