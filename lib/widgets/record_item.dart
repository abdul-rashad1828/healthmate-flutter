import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/health_record.dart';
import '../providers/health_provider.dart';
import '../screens/edit_record_screen.dart';

class RecordItem extends StatelessWidget {
  final HealthRecord record;
  const RecordItem({super.key, required this.record});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(
            'Steps: ${record.steps}  Water: ${record.water}ml'),
        subtitle: Text('Calories: ${record.calories}'),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: () =>
              Provider.of<HealthProvider>(context, listen: false)
                  .deleteRecord(record.id!),
        ),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => EditRecordScreen(record: record),
          ),
        ),
      ),
    );
  }
}
