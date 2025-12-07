import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/health_provider.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<HealthProvider>(
      builder: (_, p, __) => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _card('Steps', p.todaySteps, Colors.green,
              Icons.directions_walk),
          _card('Calories', p.todayCalories, Colors.red,
              Icons.local_fire_department),
          _card(
              'Water (ml)', p.todayWater, Colors.blue, Icons.water_drop),
        ],
      ),
    );
  }

  Widget _card(
      String title, int value, Color color, IconData icon) {
    return Card(
      color: color.withOpacity(0.15),
      child: ListTile(
        leading: Icon(icon, color: color, size: 32),
        title: Text(title),
        trailing: Text(value.toString(),
            style:
                const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      ),
    );
  }
}
