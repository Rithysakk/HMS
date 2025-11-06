import 'dart:convert';
import 'dart:io';
import '../models/patient.dart';

class DataStorageService {
  static const String dataDirectory = 'data';
  static const String patientsFile = 'data/patients.json';

  Future<void> initialize() async {
    final directory = Directory(dataDirectory);
    if (!await directory.exists()) {
      await directory.create();
    }
  }

  Future<void> savePatients(List<Patient> patients) async {
    await initialize();
    final file = File(patientsFile);
    final data = patients.map((patient) => patient.toJson()).toList();

    await file.writeAsString(jsonEncode(data));
  }

  Future<List<Patient>> loadPatients() async {
    await initialize();
    final file = File(patientsFile);
    if (!await file.exists()) {
      return [];
    }

    final contents = await file.readAsString();
    final data = jsonDecode(contents) as List;
    
    return data.map((json) => Patient.fromJson(json as Map<String, dynamic>)).toList();
  }
}