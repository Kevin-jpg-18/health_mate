import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/health_provider.dart';
import 'add_edit_record_screen.dart';
import 'widgets/record_card.dart';
import 'widgets/search_widget.dart';

class HealthRecordsScreen extends StatefulWidget {
  @override
  _HealthRecordsScreenState createState() => _HealthRecordsScreenState();
}

class _HealthRecordsScreenState extends State<HealthRecordsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Health Records'),
        actions: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AddEditRecordScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          SearchWidget(
            onSearch: (date) {
              Provider.of<HealthProvider>(context, listen: false)
                  .filterRecordsByDate(date);
            },
            onClear: () {
              Provider.of<HealthProvider>(context, listen: false).clearFilter();
            },
          ),
          Expanded(
            child: Consumer<HealthProvider>(
              builder: (context, healthProvider, child) {
                if (healthProvider.isLoading) {
                  return Center(child: CircularProgressIndicator());
                }

                if (healthProvider.records.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.list_alt, size: 64, color: Colors.grey),
                        SizedBox(height: 16),
                        Text(
                          'No health records found',
                          style: TextStyle(fontSize: 18, color: Colors.grey),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  itemCount: healthProvider.records.length,
                  itemBuilder: (context, index) {
                    final record = healthProvider.records[index];
                    return RecordCard(
                      record: record,
                      onEdit: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => AddEditRecordScreen(
                              record: record,
                            ),
                          ),
                        );
                      },
                      onDelete: () {
                        _showDeleteDialog(context, record);
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, record) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Delete Record'),
          content: Text('Are you sure you want to delete this record?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Provider.of<HealthProvider>(context, listen: false)
                    .deleteRecord(record.id!);
                Navigator.of(context).pop();
              },
              child: Text('Delete', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }
}