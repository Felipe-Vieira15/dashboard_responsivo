import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        useMaterial3: true,
      ),
      home: const ResponsiveDashboard(),
    );
  }
}

class ResponsiveDashboard extends StatelessWidget {
  const ResponsiveDashboard({super.key});

  @override
Widget build(BuildContext context) {
  final width = MediaQuery.of(context).size.width;
  final isPortrait = MediaQuery.of(context).orientation == Orientation.portrait;

  final List<DashboardCard> cards = [
    const DashboardCard(
      title: "Vendas",
      value: "R\$ 30.500",
      icon: Icons.shopping_cart,
      color: Colors.blue,
    ),
    const DashboardCard(
      title: "Usuários",
      value: "17.000",
      icon: Icons.people,
      color: Colors.green,
    ),
    const DashboardCard(
      title: "Lucro",
      value: "R\$ 11.600",
      icon: Icons.attach_money,
      color: Colors.orange,
    ),
    const DashboardCard(
      title: "Alertas",
      value: "8",
      icon: Icons.warning,
      color: Colors.red,
    ),
  ];

  return Scaffold(
    appBar: AppBar(
      title: Text(isPortrait ? "Dashboard Vertical" : "Dashboard Horizontal"),
      backgroundColor: Colors.indigo.shade50,
    ),
    drawer: const Drawer(
      child: Column(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.indigo),
            child: Center(
              child: Text(
                "Menu",
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
          ),
        ],
      ),
    ),
    body: SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          _buildResponsiveLayout(width, cards),
          const SizedBox(height: 32),
          
          if (!isPortrait || width > 600)
            const SimpleChartSection(),
        ],
      ),
    ),
    bottomNavigationBar: width < 600 && isPortrait
    ? BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home), 
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart), 
            label: "Stats",
          ),
        ],
      )
    : null,
  );
}

  Widget _buildResponsiveLayout(double width, List<DashboardCard> cards) {
    if (width < 600) {
      return Column(
        children: cards
            .map((card) => Padding(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  child: card,
                ))
            .toList(),
      );
    } else if (width < 900) {
      return Wrap(
        spacing: 16,
        runSpacing: 16,
        children: cards
            .map((card) => SizedBox(
                  width: (width / 2) - 24,
                  child: card,
                ))
            .toList(),
      );
    } else {
      return Row(
        children: cards
            .map((card) => Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: card,
                  ),
                ))
            .toList(),
      );
    }
  }
}

class DashboardCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const DashboardCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color, width: 2),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          Icon(icon, size: 40, color: color),
        ],
      ),
    );
  }
}

class SimpleChartSection extends StatelessWidget {
  const SimpleChartSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Stack(
        children: [
          const Positioned(
            top: 16,
            left: 16,
            child: Text(
              "Desempenho Semanal",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Positioned(
            bottom: 40,
            left: 50,
            child: Container(
              width: 30,
              height: 100,
              color: Colors.indigo.withOpacity(0.5),
            ),
          ),
          Positioned(
            bottom: 40,
            left: 100,
            child: Container(
              width: 30,
              height: 140,
              color: Colors.indigo,
            ),
          ),
          Positioned(
            bottom: 40,
            left: 150,
            child: Container(
              width: 30,
              height: 80,
              color: Colors.indigo.withOpacity(0.3),
            ),
          ),
          Positioned(
            bottom: 20,
            left: 0,
            right: 0,
            child: Container(
              height: 2,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}