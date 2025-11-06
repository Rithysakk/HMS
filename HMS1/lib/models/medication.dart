class Medication {
  final String name;
  final String dosage;
  final String frequency;
  final String route;      // oral, intravenous, etc.
  final DateTime startDate;
  final DateTime? endDate;
  final String prescribedBy;
  final List<String> sideEffects;
  final List<String> instructions;

  Medication({
    required this.name,
    required this.dosage,
    required this.frequency,
    required this.route,
    required this.startDate,
    this.endDate,
    required this.prescribedBy,
    this.sideEffects = const [],
    this.instructions = const [],
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'dosage': dosage,
      'frequency': frequency,
      'route': route,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate?.toIso8601String(),
      'prescribedBy': prescribedBy,
      'sideEffects': sideEffects,
      'instructions': instructions,
    };
  }

  factory Medication.fromJson(Map<String, dynamic> json) {
    return Medication(
      name: json['name'] as String,
      dosage: json['dosage'] as String,
      frequency: json['frequency'] as String,
      route: json['route'] as String,
      startDate: DateTime.parse(json['startDate'] as String),
      endDate: json['endDate'] != null ? DateTime.parse(json['endDate'] as String) : null,
      prescribedBy: json['prescribedBy'] as String,
      sideEffects: List<String>.from(json['sideEffects'] as List),
      instructions: List<String>.from(json['instructions'] as List),
    );
  }

  @override
  String toString() {
    return '''
      Medication: $name
      Dosage: $dosage
      Frequency: $frequency
      Route: $route
      Prescribed by: $prescribedBy
      Started: ${startDate.toLocal()}
      ${endDate != null ? 'Ends: ${endDate!.toLocal()}' : 'Ongoing'}
    ''';
  }
}