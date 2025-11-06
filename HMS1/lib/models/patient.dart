import 'medical_record.dart';

class Patient {
  final String id;
  final String name;
  final int age;
  final String gender;
  final String contact;
  String? currentRoom;
  bool isAdmitted;
  final List<MedicalRecord> medicalRecords;

  Patient({
    required this.id,
    required this.name,
    required this.age,
    required this.gender,
    required this.contact,
    this.currentRoom,
    this.isAdmitted = false,
    List<MedicalRecord>? medicalRecords,
  }) : medicalRecords = medicalRecords ?? [];

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'age': age,
      'gender': gender,
      'contact': contact,
      'currentRoom': currentRoom,
      'isAdmitted': isAdmitted,
      'medicalRecords': medicalRecords,
    };
  }

  factory Patient.fromJson(Map<String, dynamic> json) {
    var recordsList = json['medicalRecords'] as List;
    var records = recordsList
        .map((record) => MedicalRecord.fromJson(record as Map<String, dynamic>))
        .toList();

    return Patient(
      id: json['id'] as String,
      name: json['name'] as String,
      age: json['age'] as int,
      gender: json['gender'] as String,
      contact: json['contact'] as String,
      currentRoom: json['currentRoom'] as String?,
      isAdmitted: json['isAdmitted'] as bool,
      medicalRecords: records,
    );
  }
}