class MedicalRecord {
  final String id;
  final String patientId;
  final String doctorId;
  final String doctorName;
  final DateTime date;
  final String diagnosis;
  final String treatment;
  final String? prescription;
  final List<String> notes;

  MedicalRecord({
    required this.id,
    required this.patientId,
    required this.doctorId,
    required this.doctorName,
    required this.date,
    required this.diagnosis,
    required this.treatment,
    this.prescription,
    List<String>? notes,
  }) : notes = notes ?? [];

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'patientId': patientId,
      'doctorId': doctorId,
      'doctorName': doctorName,
      'date': date.toIso8601String(),
      'diagnosis': diagnosis,
      'treatment': treatment,
      'prescription': prescription,
      'notes': notes,
    };
  }

  factory MedicalRecord.fromJson(Map<String, dynamic> json) {
    return MedicalRecord(
      id: json['id'] as String,
      patientId: json['patientId'] as String,
      doctorId: json['doctorId'] as String,
      doctorName: json['doctorName'] as String,
      date: DateTime.parse(json['date'] as String),
      diagnosis: json['diagnosis'] as String,
      treatment: json['treatment'] as String,
      prescription: json['prescription'] as String?,
      notes: (json['notes'] as List?)?.cast<String>() ?? [],
    );
  }
}