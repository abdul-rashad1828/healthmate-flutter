import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/health_provider.dart';
import '../widgets/record_item.dart';

class RecordsListScreen extends StatelessWidget {
  const RecordsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<HealthProvider>(
      builder: (_, provider, __) => Column(
        children: [
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.calendar_today),
                onPressed: () async {
                  final d = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2100),
                  );
                  if (d != null) provider.searchByDate(d);
                },
              ),
              IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () => provider.searchByDate(null),
              ),
            ],
          ),
          Expanded(
            child: ListView.builder(
              itemCount: provider.records.length,
              itemBuilder: (_, i) =>
                  RecordItem(record: provider.records[i]),
            ),
          ),
        ],
      ),
    );
  }
}
