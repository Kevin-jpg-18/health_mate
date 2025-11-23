import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/health_provider.dart';
import 'widgets/summary_card.dart';
import 'widgets/progress_chart.dart';
import '../../utils/constants.dart';

class DashboardScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppTextStyles.dashboardTitle,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: AppColors.primary,
        elevation: 0,
      ),
      body: Consumer<HealthProvider>(
        builder: (context, healthProvider, child) {
          final summary = healthProvider.getTodaySummary();

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Today\'s Summary',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: SummaryCard(
                        title: 'Steps',
                        value: summary['steps'].toString(),
                        target: '10000',
                        color: AppColors.steps,
                        icon: Icons.directions_walk,
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: SummaryCard(
                        title: 'Calories',
                        value: summary['calories'].toString(),
                        target: '500',
                        color: AppColors.calories,
                        icon: Icons.local_fire_department,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                SummaryCard(
                  title: 'Water Intake',
                  value: '${summary['water']} ml',
                  target: '2000 ml',
                  color: AppColors.water,
                  icon: Icons.water_drop,
                ),
                SizedBox(height: 20),
                Expanded(
                  child: ProgressChart(records: healthProvider.records),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}