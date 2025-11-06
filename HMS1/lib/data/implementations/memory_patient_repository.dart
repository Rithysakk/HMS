// AI generated
import '../patient_repository.dart';
import '../../domain/patient.dart';

class MemoryPatientRepository implements PatientRepository {
  final Map<String, Patient> _patients = {};

  @override
  Future<Patient?> findById(String id) async {
    return _patients[id];
  }

  @override
  Future<List<Patient>> findAll() async {
    return _patients.values.toList();
  }

  @override
  Future<List<Patient>> findCurrentlyAdmitted() async {
    return _patients.values
        .where((patient) => patient.isCurrentlyAdmitted())
        .toList();
  }

  @override
  Future<void> save(Patient patient) async {
    _patients[patient.id] = patient;
  }

  @override
  Future<void> delete(String id) async {
    _patients.remove(id);
  }

  @override
  Future<List<Patient>> findByDoctor(String doctorId) async {
    return _patients.values
        .where((patient) => patient.assignedDoctorId == doctorId)
        .toList();
  }

  @override
  Future<List<Patient>> searchByName(String name) async {
    final lowerName = name.toLowerCase();
    return _patients.values
        .where((patient) => 
            patient.name.toLowerCase().contains(lowerName))
        .toList();
  }
}