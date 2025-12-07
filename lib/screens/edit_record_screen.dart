import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/health_record.dart';
import '../providers/health_provider.dart';

class EditRecordScreen extends StatefulWidget {
  final HealthRecord record;
  const EditRecordScreen({super.key, required this.record});

  @override
  State<EditRecordScreen> createState() => _EditRecordScreenState();
}

class _EditRecordScreenState extends State<EditRecordScreen> {
  late TextEditingController stepsCtrl;
  late TextEditingController calCtrl;
  late TextEditingController waterCtrl;

  @override
  void initState() {
    super.initState();
    stepsCtrl = TextEditingController(text: widget.record.steps.toString());
    calCtrl =
        TextEditingController(text: widget.record.calories.toString());
    waterCtrl =
        TextEditingController(text: widget.record.water.toString());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Record')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: stepsCtrl),
            TextField(controller: calCtrl),
            TextField(controller: waterCtrl),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Provider.of<HealthProvider>(context, listen: false)
                    .updateRecord(
                  HealthRecord(
                    id: widget.record.id,
                    date: widget.record.date,
                    steps: int.parse(stepsCtrl.text),
                    calories: int.parse(calCtrl.text),
                    water: int.parse(waterCtrl.text),
                  ),
                );
                Navigator.pop(context);
              },
              child: const Text('Update'),
            )
          ],
        ),
      ),
    );
  }
}
