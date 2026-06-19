import 'package:flutter_app/models/sector_report.dart';
import 'package:flutter_app/engines/market_atmosphere_engine.dart';
//import 'sector_data.dart';

class AegisReport {
  final int healthScore;
  final String riskLevel;
  final String confidence;
  final String marketRegime;
  final AtmosphereState atmosphereState;

  final List<String> reasons;
  final List<String> changes;
  final List<String> upcomingEvents;
  final List<SectorReport> sectors;

  const AegisReport({
    required this.healthScore,
    required this.riskLevel,
    required this.confidence,
    required this.marketRegime,
    required this.atmosphereState,

    required this.reasons,
    required this.changes,
    required this.upcomingEvents,
    required this.sectors,
  });
}
