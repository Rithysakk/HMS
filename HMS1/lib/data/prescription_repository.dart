// AI generated
import '../domain/prescription.dart';

abstract class PrescriptionRepository {
  Future<Prescription?> findById(String id);
  Future<List<Prescription>> findAll();
  Future<List<Prescription>> findByPatient(String patientId);
  Future<List<Prescription>> findByDoctor(String doctorId);
  Future<List<Prescription>> findActive();
  Future<void> save(Prescription prescription);
  Future<void> delete(String id);
  Future<List<Medicine>> findAllMedicines();
  Future<Medicine?> findMedicineById(String id);
  Future<void> saveMedicine(Medicine medicine);
  Future<void> saveMedicationHistory(MedicationHistory history);
  Future<List<MedicationHistory>> getMedicationHistory(String patientId);
}