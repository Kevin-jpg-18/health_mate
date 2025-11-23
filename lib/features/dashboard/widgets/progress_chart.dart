import 'package:flutter/material.dart';
import '../../../models/health_record.dart';

class ProgressChart extends StatelessWidget {
  final List<HealthRecord> records;

  const ProgressChart({Key? key, required this.records}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final recentRecords = records.take(7).toList().reversed.toList();

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Last 7 Days Progress',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey[700],
              ),
            ),
            SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: recentRecords.length,
                itemBuilder: (context, index) {
                  final record = recentRecords[index];
                  return _buildProgressItem(
                    record.date.split('-').last,
                    record.steps / 10000,
                    record.water / 2000,
                    context,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressItem(String date, double stepsProgress, double waterProgress, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: Text(
              date,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            flex: 3,
            child: Column(
              children: [
                Row(
                  children: [
                    Icon(Icons.directions_walk, size: 16, color: Colors.green),
                    SizedBox(width: 8),
                    Expanded(
                      child: LinearProgressIndicator(
                        value: stepsProgress.clamp(0.0, 1.0),
                        backgroundColor: Colors.green[100],
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.water_drop, size: 16, color: Colors.blue),
                    SizedBox(width: 8),
                    Expanded(
                      child: LinearProgressIndicator(
                        value: waterProgress.clamp(0.0, 1.0),
                        backgroundColor: Colors.blue[100],
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}