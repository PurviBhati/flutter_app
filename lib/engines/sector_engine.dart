import '../models/sector_data.dart';
import '../models/sector_report.dart';
import 'sector_health_engine.dart';

class SectorEngine {
  static List<SectorReport> analyze(List<SectorData> sectors) {
    return sectors.map((sector) {
      final health = SectorHealthEngine.calculateHealth(sector.change);

      return SectorReport(
        sector: sector.sectorName,
        health: health,
        status: SectorHealthEngine.strength(health),
        trend: "Stable",
      );
    }).toList();
  }

  static List<SectorReport> rankSectors(List<SectorReport> sectors) {
    final sorted = [...sectors];
    sorted.sort((a, b) => b.health.compareTo(a.health));
    return sorted;
  }

  static SectorReport getLeader(List<SectorReport> sectors) {
    return rankSectors(sectors).first;
  }

  static SectorReport getWeakest(List<SectorReport> sectors) {
    return rankSectors(sectors).last;
  }
}
