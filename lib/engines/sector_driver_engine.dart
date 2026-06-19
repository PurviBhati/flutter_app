import '../models/sector_driver.dart';

class SectorDriverEngine {
  static List<SectorDriver> getDrivers(String sector) {
    switch (sector) {
      case "Banking":
        return [
          SectorDriver(title: "Credit growth accelerating", impact: "Positive"),
          SectorDriver(title: "Strong FIT inflows", impact: "Positive"),
          SectorDriver(title: "Supportive RBI outlook", impact: "Positive"),
        ];

      case "FMCG":
        return [
          SectorDriver(title: "Weak consumer spending", impact: "Negative"),
        ];

      default:
        return [];
    }
  }
}
