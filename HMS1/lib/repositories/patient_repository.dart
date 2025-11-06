import '../models/patient.dart';

abstract class IPatientRepository {
  Future<void> add(Patient patient);
  Future<Patient?> getById(String id);
  Future<List<Patient>> getAll();
  Future<void> update(Patient patient);
  Future<void> delete(String id);
  Future<List<Patient>> search(String name);
  Future<List<Patient>> getCurrentlyAdmitted();
}

class InMemoryPatientRepository implements IPatientRepository {
  final List<Patient> _patients = [];

  @override
  Future<void> add(Patient patient) async {
    _patients.add(patient);
  }

  @override
  Future<Patient?> getById(String id) async {
    return _patients.firstWhere((p) => p.id == id);
  }

  @override
  Future<List<Patient>> getAll() async {
    return List.from(_patients);
  }

  @override
  Future<void> update(Patient patient) async {
    final index = _patients.indexWhere((p) => p.id == patient.id);
    if (index != -1) {
      _patients[index] = patient;
    }
  }

  @override
  Future<void> delete(String id) async {
    _patients.removeWhere((p) => p.id == id);
  }

  @override
  Future<List<Patient>> search(String name) async {
    return _patients
        .where((p) => p.name.toLowerCase().contains(name.toLowerCase()))
        .toList();
  }

  @override
  Future<List<Patient>> getCurrentlyAdmitted() async {
    return _patients.where((p) => p.isAdmitted).toList();
  }
}