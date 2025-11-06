// AI generated
import '../domain/patient.dart';

abstract class PatientRepository {
  Future<Patient?> findById(String id);
  Future<List<Patient>> findAll();
  Future<List<Patient>> findCurrentlyAdmitted();
  Future<void> save(Patient patient);
  Future<void> delete(String id);
  Future<List<Patient>> findByDoctor(String doctorId);
  Future<List<Patient>> searchByName(String name);
}