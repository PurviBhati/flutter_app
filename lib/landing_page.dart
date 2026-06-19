import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import '../widgets/nifty_chart.dart';

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> floatingAnimation;
  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    floatingAnimation = Tween<double>(
      begin: -12,
      end: 12,
    ).animate(CurvedAnimation(parent: controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Widget navItem(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        title,
        style: const TextStyle(color: Colors.white70, fontSize: 16),
      ),
    );
  }

  Widget marketCard(String symbol, String change, IconData icon) {
    bool isPositive = change.contains("+");
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.06),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white12),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, color: Colors.greenAccent, size: 28),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: isPositive
                      ? Colors.green.withOpacity(0.15)
                      : Colors.red.withOpacity(0.25),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  change,
                  style: TextStyle(
                    color: isPositive ? Colors.greenAccent : Colors.redAccent,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 30),
          Text(
            symbol,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            "Real-time market trend",
            style: TextStyle(color: Colors.white54, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget heroLeftSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.greenAccent.withOpacity(0.08),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: Colors.greenAccent.withOpacity(0.2)),
          ),

          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.auto_awesome, color: Colors.amber, size: 18),
              SizedBox(width: 8),
              Text(
                "AI Trading Intelligence",
                style: TextStyle(color: Colors.white),
              ),
            ],
          ),
        ),

        const SizedBox(height: 30),
        const Text(
          "Protect Your Capital before Chasing Profits",
          style: TextStyle(
            fontSize: 58,
            fontWeight: FontWeight.bold,
            height: 1.05,
            color: Colors.white,
          ),
        ),

        const SizedBox(height: 20),
        const Text(
          "",
          style: TextStyle(color: Colors.white70, fontSize: 18, height: 1.7),
        ),

        const SizedBox(height: 35),
        Row(
          children: [
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.greenAccent,
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 22,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              child: const Text(
                "Start Trading",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(width: 16),
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.white24),
                padding: const EdgeInsets.symmetric(
                  horizontal: 28,
                  vertical: 22,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(18),
                ),
              ),
              child: const Text(
                "Live Market",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget heroDashboard() {
    return Container(
      height: 780,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(35),
        gradient: LinearGradient(
          colors: [
            Colors.white.withOpacity(0.08),
            Colors.white.withOpacity(0.03),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: Colors.white10),
        boxShadow: [
          BoxShadow(
            color: Colors.greenAccent.withOpacity(0.08),
            blurRadius: 40,
            spreadRadius: 4,
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Market Intelligence",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Icon(Icons.analytics_outlined, color: Colors.greenAccent),
            ],
          ),

          const SizedBox(height: 25),

          Container(
            padding: EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.black26,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "NIFTY 50",
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),

                const SizedBox(height: 8),
                const Text(
                  "23,850.20",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),
                marketHealthCard(),

                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(
                      Icons.arrow_upward,
                      color: Colors.greenAccent,
                      size: 18,
                    ),
                    SizedBox(width: 4, height: 10),
                    Text(
                      "+0.84%",
                      style: TextStyle(
                        color: Colors.greenAccent,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 140, child: const NiftyChart()),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget marketHealthCard() {
    return Container(
      height: 360,
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Market Health",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Icon(Icons.monitor_heart, color: Colors.greenAccent),
            ],
          ),
          const SizedBox(height: 40),
          const Center(
            child: Text(
              "72",
              style: TextStyle(
                color: Colors.greenAccent,
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const Center(
            child: Text(
              "Market Health Score",
              style: TextStyle(color: Colors.white60),
            ),
          ),

          const SizedBox(height: 30),
          buildMetrix("Volatilitu", "Moderate"),
          buildMetrix("Risk Level", "Medium"),
          buildMetrix("Trend", "Bullish"),
        ],
      ),
    );
  }

  Widget buildMetrix(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: TextStyle(color: Colors.white60)),

          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget featureCard(IconData icon, String title, String description) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.06),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.greenAccent.withOpacity(0.15),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(
              icon,
              color: const Color.fromARGB(255, 220, 240, 105),
              size: 28,
            ),
          ),
          const SizedBox(height: 25),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            description,
            style: const TextStyle(color: Colors.white60, height: 1.6),
          ),
        ],
      ),
    );
  }

  Widget StatCard(String number, String title) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 22),
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        children: [
          Text(
            number,
            style: const TextStyle(
              color: Colors.greenAccent,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget desktopNavbar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(Icons.show_chart, color: Colors.greenAccent, size: 38),
            SizedBox(width: 12),
            Text(
              "Aegis",
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        Row(
          children: [
            navItem("Markets"),
            navItem("Analytics"),
            navItem("Features"),
            navItem("Pricing"),

            const SizedBox(width: 25),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
              decoration: BoxDecoration(
                color: Colors.greenAccent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                "Get Started",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget mobileNav() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Row(
          children: [
            Icon(Icons.show_chart, color: Colors.greenAccent),
            SizedBox(width: 8),
            Text(
              "Aegis",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ],
        ),

        Container(
          decoration: BoxDecoration(
            color: Colors.white10,
            borderRadius: BorderRadius.circular(14),
          ),
          child: IconButton(
            onPressed: () {
              Scaffold.of(context).openEndDrawer();
            },
            icon: const Icon(Icons.menu, color: Colors.white),
          ),
        ),
      ],
    );
  }

  Widget drawerItem(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 25),
      child: Text(
        title,
        style: const TextStyle(color: Colors.white, fontSize: 20),
      ),
    );
  }

  Widget navMenuItem(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Text(
        title,
        style: const TextStyle(color: Colors.white70, fontSize: 18),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: Drawer(
        backgroundColor: const Color(0xFF111827),
        child: Padding(
          padding: const EdgeInsets.only(top: 80, left: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              drawerItem("Marketing"),
              drawerItem("Analytics"),
              drawerItem("Features"),
              drawerItem("Pricing"),

              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {},
                child: const Text("Get started"),
              ),
            ],
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF0F172A), Color(0xFF111827), Color(0xFF1E293B)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                top: -180,
                left: -180,

                child: Container(
                  width: 350,
                  height: 350,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color.fromARGB(
                          255,
                          108,
                          255,
                          79,
                        ).withOpacity(0.28),
                        blurRadius: 200,
                        spreadRadius: 90,
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                bottom: -180,
                right: -180,
                child: Container(
                  width: 350,
                  height: 350,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color.fromARGB(
                          255,
                          251,
                          64,
                          64,
                        ).withOpacity(0.28),
                        blurRadius: 200,
                        spreadRadius: 90,
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 50,
                ),
                child: Column(
                  children: [
                    Builder(
                      builder: (context) {
                        final isMobile =
                            MediaQuery.of(context).size.width < 768;
                        return isMobile ? mobileNav() : desktopNavbar();
                      },
                    ),
                    const SizedBox(height: 70),
                    LayoutBuilder(
                      builder: (context, Constraints) {
                        bool isMobile = Constraints.maxWidth < 900;
                        return isMobile
                            ? Column(
                                children: [
                                  heroLeftSection(),
                                  const SizedBox(height: 40),
                                  heroDashboard(),
                                ],
                              )
                            : Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Expanded(flex: 5, child: heroLeftSection()),
                                  const SizedBox(width: 50),
                                  Expanded(flex: 4, child: heroDashboard()),
                                ],
                              );
                      },
                    ),

                    const SizedBox(height: 80),
                    const Text(
                      "Features",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 25),
                    Row(
                      children: [
                        Expanded(
                          child: featureCard(
                            Icons.money_off,
                            "Stocks",
                            "Smart predictive signals for better tradinb=g decisions",
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: featureCard(
                            Icons.show_chart,
                            "Trading",
                            "Monitor stock movemonts and market trends in real time",
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: featureCard(
                            Icons.smart_toy,
                            "AI Analytics",
                            "AI-powered insights for safer and smarter investments",
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 90),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 35,
                        horizontal: 30,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.06),
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: Colors.white12),
                      ),

                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Column(
                            children: const [
                              Text(
                                "10k+",
                                style: TextStyle(
                                  color: Colors.greenAccent,
                                  fontSize: 34,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              SizedBox(height: 8),
                              Text(
                                "Active Traders",
                                style: TextStyle(color: Colors.white70),
                              ),
                            ],
                          ),

                          Container(
                            height: 60,
                            width: 1,
                            color: Colors.white12,
                          ),
                          Column(
                            children: const [
                              Text(
                                "99%",
                                style: TextStyle(
                                  color: Colors.greenAccent,
                                  fontSize: 34,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              SizedBox(height: 8),
                              Text(
                                "Prediction Acccuracy",
                                style: TextStyle(color: Colors.white70),
                              ),
                            ],
                          ),

                          Container(
                            height: 60,
                            width: 1,
                            color: Colors.white12,
                          ),
                          Column(
                            children: const [
                              Text(
                                "24/7",
                                style: TextStyle(
                                  color: Colors.greenAccent,
                                  fontSize: 34,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              SizedBox(height: 8),
                              Text(
                                "Marketing Monitoring",
                                style: TextStyle(color: Colors.white70),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 60),
                    const Text(
                      "Market Overview",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 30),
                    Row(
                      children: [
                        Expanded(
                          child: marketCard(
                            "AAPL",
                            "+2.34%",
                            Icons.trending_up,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: marketCard(
                            "BTC",
                            "+4.91%",
                            Icons.currency_bitcoin,
                          ),
                        ),

                        const SizedBox(width: 12),
                        Expanded(
                          child: marketCard("TSLA", "-1.10%", Icons.show_chart),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
