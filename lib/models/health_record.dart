class HealthRecord {
  final int? id;
  final DateTime date;
  final int steps;
  final int calories;
  final int water;

  HealthRecord({
    this.id,
    required this.date,
    required this.steps,
    required this.calories,
    required this.water,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'date': date.toIso8601String(),
        'steps': steps,
        'calories': calories,
        'water': water,
      };

  factory HealthRecord.fromMap(Map<String, dynamic> map) {
    return HealthRecord(
      id: map['id'],
      date: DateTime.parse(map['date']),
      steps: map['steps'],
      calories: map['calories'],
      water: map['water'],
    );
  }
}
