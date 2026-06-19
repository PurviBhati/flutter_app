class SectorRotationEngine {
  static String analyze({
    required String leaderSector,
    required String weakestScore,
  }) {
    if (leaderSector == "Banking" ||
        leaderSector == "Auto" ||
        leaderSector == "Realty") {
      return "Capital appears to be rotating into growth-sensitive sectors, suggesting increasing investor risk appetite.";
    }

    if (leaderSector == "FMCG" ||
        leaderSector == "Pharma" ||
        leaderSector == "Utilites") {
      return "Invertors appear to be positioning defensively and reducing exposure to higher-risk sectors";
    }

    if (leaderSector == "IT") {
      return "Technology leadership suggests invertors are favoring earnings growth and gloabl exposure.";
    }

    return "Sector participating remains mixed with no clear rotation trend";
  }
}
