import 'package:flutter/material.dart';
import 'package:flutter_app/data/market_indices.dart';
import 'package:flutter_app/engines/sector_engine.dart';
import 'package:flutter_app/models/market_data.dart';
import '../engines/aegis_engine.dart';
import '../models/aegis_report.dart';
import '../models/index_report.dart';
import '../engines/market_scanner.dart';
import '../engines/sector_driver_engine.dart';
import '../engines/market_narrative_engine.dart';
import '../engines/sector_rotation_engine.dart';

class MarketHealthPage extends StatefulWidget {
  const MarketHealthPage({super.key});

  @override
  State<MarketHealthPage> createState() => _MarketHealthPageState();
}

class _MarketHealthPageState extends State<MarketHealthPage> {
  // --- Colors ---
  static const Color bgBase = Color(0xFF0B1F33);
  static const Color bgCard = Color(0xFF132A42);
  static const Color bgCardInner = Color(0xFF1B3654);
  static const Color gold = Color(0xFFD4A017);
  static const Color teal = Color(0xFF1FA89A);
  static const Color aqua = Color(0xFF5DD6E8);
  static const Color indigo = Color(0xFF6B6FCF);
  static const Color textPrimary = Color(0xFFF5F7FA);
  static const Color textSecondary = Color(0xFFB8C4D1);
  static const Color amber = Color(0xFFF2A541);
  static const Color red = Color(0xFFD95C5C);
  static const Color accentGreen = teal;

  final market = MarketData(
    niftyChange: 0.84,
    bankNiftyChange: 1.21,
    sensexChange: 0.73,
    midcapChange: 0.42,
    vix: 14.2,
  );

  late AegisReport report;
  late List<IndexReport> reports;
  late IndexReport selectedIndex;

  int selectedTab = 0;

  @override
  void initState() {
    super.initState();
    report = AegisEngine.analyze(
      market: market,
      previousHealth: 65,
      sectors: sectors,
    );
    reports = MarketScanner.scan();
    selectedIndex = reports.first;
  }

  // --- Color Helpers ---
  Color _healthColor(int score) {
    if (score >= 75) return accentGreen;
    if (score >= 50) return amber;
    return red;
  }

  Color _atmosphereColor(String label) {
    switch (label) {
      case 'Risk On':
      case 'Bullish':
        return accentGreen;
      case 'Cautiously Bullish':
        return amber;
      case 'Neutral':
        return const Color(0xFF8B949E);
      case 'Defensive':
        return const Color(0xFFFF7043);
      case 'Risk Off':
        return red;
      default:
        return const Color(0xFF8B949E);
    }
  }

  Color _scoreColor(int score) {
    if (score >= 75) return accentGreen;
    if (score >= 50) return amber;
    return red;
  }

  // --- Reusable Widgets ---
  Widget _sectionLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 11,
        letterSpacing: 2,
        color: textSecondary,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _pill(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.3), width: 1),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }

  Widget _statItem(String label, String value, Color color) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 11, color: textSecondary)),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }

  Widget _verticalDivider() {
    return Container(
      width: 1,
      height: 30,
      color: Colors.white.withValues(alpha: 0.08),
    );
  }

  Widget _horizontalDivider() {
    return Container(height: 1, color: Colors.white.withValues(alpha: 0.06));
  }

  // --- Top Hero Card ---
  Widget _heroCard() {
    final isPositive = selectedIndex.percentageChange >= 0;
    final changeColor = isPositive ? accentGreen : red;
    final healthColor = _scoreColor(selectedIndex.healthScore);
    final atmosphereColor = _atmosphereColor(report.atmosphereState.label);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: bgCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: healthColor.withValues(alpha: 0.3), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                selectedIndex.name,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: textSecondary,
                  letterSpacing: 1,
                ),
              ),
              _pill(report.atmosphereState.label, atmosphereColor),
            ],
          ),
          const SizedBox(height: 12),

          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                selectedIndex.currentPrice.toStringAsFixed(2),
                style: const TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                  color: textPrimary,
                  height: 1,
                ),
              ),
              const SizedBox(width: 12),
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  children: [
                    Icon(
                      isPositive ? Icons.arrow_upward : Icons.arrow_downward,
                      size: 14,
                      color: changeColor,
                    ),
                    Text(
                      "${isPositive ? '+' : ''}${selectedIndex.percentageChange.toStringAsFixed(2)}%",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: changeColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: bgCardInner,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _statItem(
                  "Health",
                  "${selectedIndex.healthScore}",
                  healthColor,
                ),
                _verticalDivider(),
                _statItem(
                  "Risk",
                  selectedIndex.riskLevel,
                  _scoreColor(selectedIndex.healthScore),
                ),
                _verticalDivider(),
                _statItem("VIX", "${market.vix}", textSecondary),
                _verticalDivider(),
                _statItem("Confidence", report.confidence, accentGreen),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- Info Boxes Row ---
  Widget _infoBoxes() {
    return Row(
      children: [
        _infoBox(
          title: "Atmosphere",
          value: report.atmosphereState.label,
          color: _atmosphereColor(report.atmosphereState.label),
        ),
        const SizedBox(width: 10),
        _infoBox(title: "Regime", value: report.marketRegime, color: amber),
        const SizedBox(width: 10),
        _infoBox(
          title: "Market Risk",
          value: report.riskLevel,
          color: _scoreColor(report.healthScore),
        ),
      ],
    );
  }

  Widget _infoBox({
    required String title,
    required String value,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [bgCard, bgCardInner],
          ),
          border: Border.all(color: color.withValues(alpha: 0.35), width: 1),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.12),
              blurRadius: 20,
              spreadRadius: 1,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 10,
                letterSpacing: 1,
                color: textSecondary,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              value,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectorCard() {
    final ranked = SectorEngine.rankSectors(report.sectors);
    final leader = SectorEngine.getLeader(report.sectors);
    final weakest = SectorEngine.getWeakest(report.sectors);
    final drivers = SectorDriverEngine.getDrivers(leader.sector);
    final narrative = MarketNarrativeEngine.generate(
      leaderSector: leader.sector,
      weakestSector: weakest.sector,
    );
    final rotation = SectorRotationEngine.analyze(
      leaderSector: leader.sector,
      weakestScore: weakest.sector,
    );

    return Container(
      padding: const EdgeInsets.all(16),
      width: double.infinity,
      decoration: BoxDecoration(
        color: bgCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: accentGreen.withValues(alpha: 0.15),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Sector Intelligence",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: accentGreen,
            ),
          ),
          const SizedBox(height: 14),

          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: bgCardInner,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                const Icon(Icons.emoji_events, color: accentGreen, size: 18),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    "Leading Sector: ${leader.sector}",
                    style: const TextStyle(
                      color: textPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Text(
                  "${leader.health}",
                  style: const TextStyle(
                    color: accentGreen,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),

          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: bgCardInner,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                const Icon(Icons.warning_rounded, color: amber, size: 18),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    "Weakest Sector: ${weakest.sector}",
                    style: const TextStyle(
                      color: textPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Text(
                  "${weakest.health}",
                  style: const TextStyle(
                    color: red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          Text(
            "Why ${leader.sector} Is Leading?",
            style: const TextStyle(
              color: accentGreen,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 10),

          ...drivers.map(
            (driver) => Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: bgCardInner,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  const Icon(Icons.arrow_upward, color: accentGreen, size: 14),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      driver.title,
                      style: const TextStyle(color: textPrimary),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          _narrativeCard(narrative),
          const SizedBox(height: 16),
          _rotationCard(rotation),
          const SizedBox(height: 16),

          ...ranked.map(
            (sector) => Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: bgCardInner,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      sector.sector,
                      style: const TextStyle(
                        color: textPrimary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Text(
                    "${sector.health}",
                    style: TextStyle(
                      color: _scoreColor(sector.health),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    sector.status,
                    style: TextStyle(
                      color: _scoreColor(sector.health),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _intelCard({
    required IconData icon,
    required String title,
    required Color color,
    required List<String> items,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      width: double.infinity,
      decoration: BoxDecoration(
        color: bgCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.15), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color, size: 16),
              ),
              const SizedBox(width: 10),
              Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ...items.map(
            (e) => Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: bgCardInner,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 5),
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      e,
                      style: const TextStyle(
                        fontSize: 13,
                        color: textSecondary,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _narrativeCard(String narrative) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bgCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: accentGreen.withValues(alpha: 0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.auto_awesome, color: accentGreen, size: 18),
              SizedBox(width: 8),
              Text(
                "Market Narrative",
                style: TextStyle(
                  color: accentGreen,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            narrative,
            style: const TextStyle(
              color: textSecondary,
              height: 1.6,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget _rotationCard(String rotation) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bgCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: amber.withValues(alpha: 0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.sync_alt, color: amber, size: 18),
              SizedBox(width: 8),
              Text(
                "Sector Rotation",
                style: TextStyle(
                  color: amber,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            rotation,
            style: const TextStyle(
              color: textSecondary,
              height: 1.6,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  // --- Index Table ---
  Widget _indexTable() {
    return Container(
      decoration: BoxDecoration(
        color: bgCard,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          // Table header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: const [
                Expanded(
                  flex: 3,
                  child: Text(
                    "INDEX",
                    style: TextStyle(
                      fontSize: 10,
                      letterSpacing: 1.5,
                      color: textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Text(
                    "PRICE",
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      fontSize: 10,
                      letterSpacing: 1.5,
                      color: textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    "CHANGE",
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      fontSize: 10,
                      letterSpacing: 1.5,
                      color: textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    "HEALTH",
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      fontSize: 10,
                      letterSpacing: 1.5,
                      color: textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    "RISK",
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      fontSize: 10,
                      letterSpacing: 1.5,
                      color: textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          _horizontalDivider(),

          // Table rows
          ...reports.map((index) {
            final isSelected = selectedIndex.name == index.name;
            final isPositive = index.percentageChange >= 0;
            final changeColor = isPositive ? accentGreen : red;
            final healthColor = _scoreColor(index.healthScore);

            return GestureDetector(
              onTap: () => setState(() => selectedIndex = index),
              child: Container(
                decoration: BoxDecoration(
                  color: isSelected
                      ? accentGreen.withValues(alpha: 0.06)
                      : Colors.transparent,
                  border: isSelected
                      ? const Border(
                          left: BorderSide(color: accentGreen, width: 3),
                        )
                      : null,
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                child: Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: Text(
                        index.name,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: isSelected ? accentGreen : textPrimary,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 3,
                      child: Text(
                        index.currentPrice.toStringAsFixed(2),
                        textAlign: TextAlign.right,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: textPrimary,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Icon(
                            isPositive
                                ? Icons.arrow_upward
                                : Icons.arrow_downward,
                            size: 10,
                            color: changeColor,
                          ),
                          Text(
                            "${isPositive ? '+' : ''}${index.percentageChange.toStringAsFixed(2)}%",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: changeColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        "${index.healthScore}",
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: healthColor,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        index.riskLevel,
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          fontSize: 12,
                          color: healthColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _tabContent() {
    switch (selectedTab) {
      case 0:
        return Column(
          children: [
            _intelCard(
              icon: Icons.trending_up,
              title: "Market Changes",
              color: amber,
              items: report.changes,
            ),
            const SizedBox(height: 10),
            _intelCard(
              icon: Icons.event_outlined,
              title: "Upcoming Events",
              color: const Color(0xFF7C83FD),
              items: report.upcomingEvents,
            ),
          ],
        );
      case 1:
        return _sectorCard();
      case 2:
        return _intelCard(
          icon: Icons.event_outlined,
          title: "Upcoming Events",
          color: const Color(0xFF7C83FD),
          items: report.upcomingEvents,
        );
      case 3:
        return const Center(
          child: Text(
            "Risk Engine Coming Soon",
            style: TextStyle(color: textSecondary),
          ),
        );
      case 4:
        return const Center(
          child: Text(
            "Research Terminal Coming Soon",
            style: TextStyle(color: textSecondary),
          ),
        );
      default:
        return const SizedBox();
    }
  }

  Widget _intelligenceTabs() {
    final tabs = ["Overview", "Sectors", "Events", "Risks", "Research"];

    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: bgCard,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: List.generate(tabs.length, (index) {
          final selected = selectedTab == index;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => selectedTab = index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: selected
                      ? accentGreen.withValues(alpha: 0.15)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  tabs[index],
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: selected ? accentGreen : textSecondary,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgBase,
      appBar: AppBar(
        backgroundColor: bgBase,
        elevation: 0,
        title: const Row(
          children: [
            Icon(Icons.trending_up, color: accentGreen, size: 20),
            SizedBox(width: 8),
            Text(
              "Aegis",
              style: TextStyle(
                color: textPrimary,
                fontWeight: FontWeight.bold,
                fontSize: 18,
                letterSpacing: 1.5,
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
              decoration: BoxDecoration(
                color: accentGreen.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: accentGreen.withValues(alpha: 0.4),
                  width: 1,
                ),
              ),
              child: const Text(
                "Live",
                style: TextStyle(
                  color: accentGreen,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _heroCard(),
            const SizedBox(height: 14),

            _infoBoxes(),
            const SizedBox(height: 14),

            _sectionLabel("INDICES"),
            const SizedBox(height: 10),
            _indexTable(), // ← was missing from build()
            const SizedBox(height: 14),

            _intelligenceTabs(),
            const SizedBox(height: 14),
            _tabContent(),
          ],
        ),
      ),
    );
  }
}
