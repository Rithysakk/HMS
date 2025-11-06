// AI generated
import '../domain/prescription.dart';
import '../data/prescription_repository.dart';
import '../data/staff_repository.dart';
import '../domain/staff.dart';
import 'package:uuid/uuid.dart';

class PrescriptionService {
  final PrescriptionRepository _prescriptionRepository;
  final StaffRepository _staffRepository;
  final _uuid = const Uuid();

  PrescriptionService(this._prescriptionRepository, this._staffRepository);

  Future<Prescription> createPrescription({
    required String patientId,
    required String doctorId,
    required DateTime expiryDate,
  }) async {
    final doctor = await _staffRepository.findById(doctorId);
    if (doctor == null || doctor is! Doctor) {
      throw Exception('Doctor not found');
    }

    final prescription = Prescription(
      id: _uuid.v4(),
      patientId: patientId,
      doctorId: doctorId,
      issueDate: DateTime.now(),
      expiryDate: expiryDate,
    );

    await _prescriptionRepository.save(prescription);
    return prescription;
  }

  Future<void> addPrescriptionItem({
    required String prescriptionId,
    required String medicineId,
    required int quantity,
    required String dosage,
    required String frequency,
    String? instructions,
  }) async {
    final prescription = await _prescriptionRepository.findById(prescriptionId);
    if (prescription == null) {
      throw Exception('Prescription not found');
    }

    final medicine = await _prescriptionRepository.findMedicineById(medicineId);
    if (medicine == null) {
      throw Exception('Medicine not found');
    }

    if (!medicine.hasStock(quantity)) {
      throw Exception('Insufficient medicine stock');
    }

    final item = PrescriptionItem(
      medicineId: medicineId,
      medicineName: medicine.name,
      quantity: quantity,
      dosage: dosage,
      frequency: frequency,
      unitPrice: medicine.unitPrice,
      instructions: instructions,
    );

    prescription.addItem(item);
    medicine.removeFromStock(quantity);

    await _prescriptionRepository.save(prescription);
    await _prescriptionRepository.saveMedicine(medicine);
  }

  Future<void> recordMedicationAdministration({
    required String prescriptionId,
    required String medicineId,
    required String nurseId,
    String? notes,
  }) async {
    final nurse = await _staffRepository.findById(nurseId);
    if (nurse == null || nurse is! Nurse) {
      throw Exception('Nurse not found');
    }

    final history = MedicationHistory(
      prescriptionId: prescriptionId,
      medicineId: medicineId,
      administeredTime: DateTime.now(),
      administeringNurseId: nurseId,
      notes: notes,
    );

    await _prescriptionRepository.saveMedicationHistory(history);
  }

  Future<List<Prescription>> getActivePrescriptions() async {
    return _prescriptionRepository.findActive();
  }

  Future<List<Prescription>> getPatientPrescriptions(String patientId) async {
    return _prescriptionRepository.findByPatient(patientId);
  }

  Future<void> deactivatePrescription(String prescriptionId) async {
    final prescription = await _prescriptionRepository.findById(prescriptionId);
    if (prescription == null) {
      throw Exception('Prescription not found');
    }

    prescription.deactivate();
    await _prescriptionRepository.save(prescription);
  }

  Future<List<Medicine>> getAllMedicines() async {
    return _prescriptionRepository.findAllMedicines();
  }

  Future<void> addMedicine({
    required String name,
    required String description,
    required double unitPrice,
    required int stockQuantity,
  }) async {
    final medicine = Medicine(
      id: _uuid.v4(),
      name: name,
      description: description,
      unitPrice: unitPrice,
      stockQuantity: stockQuantity,
    );

    await _prescriptionRepository.saveMedicine(medicine);
  }

  Future<void> updateMedicineStock(String medicineId, int quantity) async {
    final medicine = await _prescriptionRepository.findMedicineById(medicineId);
    if (medicine == null) {
      throw Exception('Medicine not found');
    }

    medicine.addToStock(quantity);
    await _prescriptionRepository.saveMedicine(medicine);
  }

  Future<List<MedicationHistory>> getPatientMedicationHistory(String patientId) async {
    return _prescriptionRepository.getMedicationHistory(patientId);
  }
}