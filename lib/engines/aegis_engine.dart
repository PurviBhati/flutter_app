import 'package:flutter_app/models/sector_data.dart';

import '../models/aegis_report.dart';
import '../models/market_data.dart';
import 'market_health_engine.dart';
import 'reason_engine.dart';
import 'market_change_engine.dart';
import 'event_engine.dart';
import 'market_atmosphere_engine.dart';
//import 'package:flutter_app/models/sector_report.dart';
import 'sector_engine.dart';

class AegisEngine {
  static AegisReport analyze({
    required MarketData market,
    required int previousHealth,
    required List<SectorData> sectors,
  }) {
    final health = MarketHealthEngine.calculateHealth(
      nifty: market.niftyChange,
      bankNifty: market.bankNiftyChange,
      sensex: market.sensexChange,
      midcap: market.midcapChange,
      vix: market.vix,
    );
    final atmosphere = MarketAtmosphereEngine.evaluate(
      health: health,
      vix: market.vix,
    );
    final sectorReport = SectorEngine.analyze(sectors);
    return AegisReport(
      healthScore: health,
      sectors: sectorReport,
      riskLevel: MarketHealthEngine.calculateRisk(
        healthScore: health,
        vix: market.vix,
      ),
      confidence: MarketHealthEngine.calculateConfidence(health),
      marketRegime: MarketHealthEngine.marketRegime(
        healthScore: health,
        vix: market.vix,
      ),
      atmosphereState: atmosphere,
      reasons: ReasonEngine.generateReasons(
        nifty: market.niftyChange,
        bankNifty: market.bankNiftyChange,
        sensex: market.sensexChange,
        midcap: market.midcapChange,
        vix: market.vix,
      ),
      changes: MarketChangeEngine.compare(
        previousHealth: previousHealth,
        currentHealth: health,
      ),
      upcomingEvents: EventEngine.upcomingEvents(),
    );
  }
}
