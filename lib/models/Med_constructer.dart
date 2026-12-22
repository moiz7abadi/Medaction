class MedConstructer {
  final String name;
  final String notes;
  final int dosage;
  final DateTime reminderTime;
  final int timesperday;
  int? id;

  MedConstructer({
    required this.name,
    required this.notes,
    required this.dosage,
    required this.reminderTime,
    required this.timesperday,
    this.id,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'notes': notes,
      'dosage': dosage,
      'reminderTime': reminderTime.toIso8601String(),
      'timesperday': timesperday,
    };
  }

  factory MedConstructer.fromMap(Map<String, dynamic> map) {
    return MedConstructer(
      id: map['id'],
      name: map['name'],
      notes: map['notes'],
      dosage: map['dosage'],
      reminderTime: DateTime.parse(map['reminderTime']),
      timesperday: map['timesperday'],
    );
  }
}
