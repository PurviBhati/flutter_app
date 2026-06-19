class ReasonEngine {
  static List<String> generateReasons({
    required double nifty,
    required double bankNifty,
    required double sensex,
    required double midcap,
    required double vix,
  }) {
    List<String> reasons = [];
    if (nifty > 0.5) {
      reasons.add("Nifty showing strong momentum");
    }
    if (bankNifty > 0.5) {
      reasons.add("Banking sector leading the market");
    }
    if (midcap > 0.5) {
      reasons.add("Midcaps participating in the rally");
    }
    if (vix < 15) {
      reasons.add("Volatility remains controlled");
    }
    if (vix > 20) {
      reasons.add("Market volatility increasing");
    }
    return reasons;
  }
}
