class MarketNarrativeEngine {
  static String generate({
    required String leaderSector,
    required String weakestSector,
  }) {
    if (leaderSector == "Banking") {
      return "Strong participation in Banking suggests investors are positioning for econimic growth and improving credits condition. Risk appetite remains positive while defensive sectors continue to lag.";
    }

    if (leaderSector == "IT") {
      return "Technology leadership suggests invertors are favoring growth-oriented opportunities and global earnings exposure.";
    }

    return "Market Pariticipation remains mixed with no dominant sector leadership emerging";
  }
}
