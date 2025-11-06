// AI generated
class MedicalRecord {
  final DateTime date;
  final String diagnosis;
  final String treatment;
  final String doctorId;

  MedicalRecord({
    required this.date,
    required this.diagnosis,
    required this.treatment,
    required this.doctorId,
  });
}

import 'package:json_annotation/json_annotation.dart';

class Patient {
  final String id;
  final String name;
  final int age;
  String? assignedDoctorId;
  String? assignedRoomId;
  String? assignedBedId;
  final List<MedicalRecord> medicalHistory;
  final List<String> prescriptionIds;
  DateTime? checkInTime;
  DateTime? checkOutTime;

  Patient({
    required this.id,
    required this.name,
    required this.age,
    this.assignedDoctorId,
    this.assignedRoomId,
    this.assignedBedId,
    List<MedicalRecord>? medicalHistory,
    List<String>? prescriptionIds,
    this.checkInTime,
    this.checkOutTime,
  })  : medicalHistory = medicalHistory ?? [],
        prescriptionIds = prescriptionIds ?? [];

  bool isCurrentlyAdmitted() {
    return checkInTime != null && checkOutTime == null;
  }

  void checkIn({
    required String doctorId,
    required String roomId,
    required String bedId,
  }) {
    if (isCurrentlyAdmitted()) {
      throw Exception('Patient is already admitted');
    }
    assignedDoctorId = doctorId;
    assignedRoomId = roomId;
    assignedBedId = bedId;
    checkInTime = DateTime.now();
    checkOutTime = null;
  }

  void checkOut() {
    if (!isCurrentlyAdmitted()) {
      throw Exception('Patient is not currently admitted');
    }
    assignedDoctorId = null;
    assignedRoomId = null;
    assignedBedId = null;
    checkOutTime = DateTime.now();
  }

  void addMedicalRecord(MedicalRecord record) {
    medicalHistory.add(record);
  }

  void addPrescription(String prescriptionId) {
    prescriptionIds.add(prescriptionId);
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'age': age,
      'assignedDoctorId': assignedDoctorId,
      'assignedRoomId': assignedRoomId,
      'assignedBedId': assignedBedId,
      'checkInTime': checkInTime?.toIso8601String(),
      'checkOutTime': checkOutTime?.toIso8601String(),
      'medicalHistory': medicalHistory.map((record) => {
        'date': record.date.toIso8601String(),
        'diagnosis': record.diagnosis,
        'treatment': record.treatment,
        'doctorId': record.doctorId,
      }).toList(),
      'prescriptionIds': prescriptionIds,
    };
  }

  factory Patient.fromJson(Map<String, dynamic> json) {
    return Patient(
      id: json['id'] as String,
      name: json['name'] as String,
      age: json['age'] as int,
      assignedDoctorId: json['assignedDoctorId'] as String?,
      assignedRoomId: json['assignedRoomId'] as String?,
      assignedBedId: json['assignedBedId'] as String?,
      checkInTime: json['checkInTime'] != null ? DateTime.parse(json['checkInTime'] as String) : null,
      checkOutTime: json['checkOutTime'] != null ? DateTime.parse(json['checkOutTime'] as String) : null,
      medicalHistory: (json['medicalHistory'] as List).map((record) => MedicalRecord(
        date: DateTime.parse(record['date'] as String),
        diagnosis: record['diagnosis'] as String,
        treatment: record['treatment'] as String,
        doctorId: record['doctorId'] as String,
      )).toList(),
      prescriptionIds: (json['prescriptionIds'] as List).cast<String>(),
    );
  }
}