import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/health_provider.dart';
import '../models/health_record.dart';

class AddRecordScreen extends StatefulWidget {
  const AddRecordScreen({super.key});

  @override
  State<AddRecordScreen> createState() => _AddRecordScreenState();
}

class _AddRecordScreenState extends State<AddRecordScreen> {
  final _formKey = GlobalKey<FormState>();
  final stepsCtrl = TextEditingController();
  final calCtrl = TextEditingController();
  final waterCtrl = TextEditingController();

  String? validate(String? v) =>
      v == null || v.isEmpty ? 'Required field' : null;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            TextFormField(
              controller: stepsCtrl,
              decoration: const InputDecoration(
                labelText: 'Steps',
                prefixIcon:
                    Icon(Icons.directions_walk, color: Colors.green),
              ),
              keyboardType: TextInputType.number,
              validator: validate,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: calCtrl,
              decoration: const InputDecoration(
                labelText: 'Calories',
                prefixIcon:
                    Icon(Icons.local_fire_department, color: Colors.red),
              ),
              keyboardType: TextInputType.number,
              validator: validate,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: waterCtrl,
              decoration: const InputDecoration(
                labelText: 'Water (ml)',
                prefixIcon:
                    Icon(Icons.water_drop, color: Colors.blue),
              ),
              keyboardType: TextInputType.number,
              validator: validate,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  Provider.of<HealthProvider>(context, listen: false)
                      .addRecord(
                    HealthRecord(
                      date: DateTime.now(),
                      steps: int.parse(stepsCtrl.text),
                      calories: int.parse(calCtrl.text),
                      water: int.parse(waterCtrl.text),
                    ),
                  );
                  stepsCtrl.clear();
                  calCtrl.clear();
                  waterCtrl.clear();
                }
              },
              child: const Text('Save Record'),
            ),
          ],
        ),
      ),
    );
  }
}
