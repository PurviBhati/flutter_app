class AtmosphereState {
  final String label;
  final String description;

  const AtmosphereState({required this.label, required this.description});
}

class MarketAtmosphereEngine {
  static AtmosphereState evaluate({required int health, required double vix}) {
    if (health >= 80 && vix <= 14) {
      return const AtmosphereState(
        label: 'Risk On',
        description:
            'Market is healthy and volatility is low. Conditions favour active participation.',
      );
    }

    if (health >= 75 && vix <= 16) {
      return const AtmosphereState(
        label: 'Bullish',
        description:
            'Broad market strength with manageable volatility. Trending enviroment.',
      );
    }
    if (health >= 65 && vix <= 18) {
      return const AtmosphereState(
        label: 'Cautiously Bullish',
        description:
            'Positive bias but volatility is rising. Selective exposure is advisable.',
      );
    }
    if (health >= 50 && vix <= 20) {
      return const AtmosphereState(
        label: 'Neutral',
        description:
            'No clear directional bias. Market is in a wait-and-watch phase',
      );
    }

    if (health >= 40 && vix <= 22) {
      return const AtmosphereState(
        label: 'Defensive',
        description:
            'Market stress is elevated. Capital preservation takes priority.',
      );
    }
    return const AtmosphereState(
      label: 'Risk Off',
      description:
          'High volatility and weak market health. Unfavourable conditions for fresh exposure.',
    );
  }
}
