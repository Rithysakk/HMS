// AI generated
import '../prescription_repository.dart';
import '../../domain/prescription.dart';

class MemoryPrescriptionRepository implements PrescriptionRepository {
  final Map<String, Prescription> _prescriptions = {};
  final Map<String, Medicine> _medicines = {};
  final List<MedicationHistory> _medicationHistory = [];

  @override
  Future<Prescription?> findById(String id) async {
    return _prescriptions[id];
  }

  @override
  Future<List<Prescription>> findAll() async {
    return _prescriptions.values.toList();
  }

  @override
  Future<List<Prescription>> findByPatient(String patientId) async {
    return _prescriptions.values
        .where((prescription) => prescription.patientId == patientId)
        .toList();
  }

  @override
  Future<List<Prescription>> findByDoctor(String doctorId) async {
    return _prescriptions.values
        .where((prescription) => prescription.doctorId == doctorId)
        .toList();
  }

  @override
  Future<List<Prescription>> findActive() async {
    return _prescriptions.values
        .where((prescription) => prescription.isValid())
        .toList();
  }

  @override
  Future<void> save(Prescription prescription) async {
    _prescriptions[prescription.id] = prescription;
  }

  @override
  Future<void> delete(String id) async {
    _prescriptions.remove(id);
  }

  @override
  Future<List<Medicine>> findAllMedicines() async {
    return _medicines.values.toList();
  }

  @override
  Future<Medicine?> findMedicineById(String id) async {
    return _medicines[id];
  }

  @override
  Future<void> saveMedicine(Medicine medicine) async {
    _medicines[medicine.id] = medicine;
  }

  @override
  Future<void> saveMedicationHistory(MedicationHistory history) async {
    _medicationHistory.add(history);
  }

  @override
  Future<List<MedicationHistory>> getMedicationHistory(String patientId) async {
    return _medicationHistory
        .where((history) {
          var prescription = _prescriptions[history.prescriptionId];
          return prescription?.patientId == patientId;
        })
        .toList();
  }
}