import 'package:flutter_app/models/sector_data.dart';

import '../models/market_index.dart';

final marketIndices = [
  MarketIndex(name: "Nifty 50", change: 0.84, vix: 14.2),
  MarketIndex(name: "Bank Nifty", change: 1.21, vix: 14.2),
  MarketIndex(name: "SENSEX", change: 0.73, vix: 14.2),
  MarketIndex(name: "Midcap", change: 0.42, vix: 14.2),
  MarketIndex(name: "FinNIFTY", change: 0.65, vix: 14.2),
];

final sectors = [
  SectorData(sectorName: "Banking", change: 1.6),
  SectorData(sectorName: "IT", change: 0.4),
  SectorData(sectorName: "Pharma", change: 0.8),
  SectorData(sectorName: "Auto", change: 1.2),
  SectorData(sectorName: "FMCG", change: -0.5),
];
