// AI generated
import 'package:uuid/uuid.dart';
import '../models/patient.dart';
import '../models/medical_record.dart';
import '../repositories/patient_repository.dart';
import '../repositories/room_repository.dart';
import '../repositories/staff_repository.dart';
import 'data_storage_service.dart';

class PatientService {
  final IPatientRepository _patientRepository;
  final IRoomRepository _roomRepository;
  final IStaffRepository _staffRepository;
  final DataStorageService _storageService;
  final _uuid = const Uuid();

  PatientService(
    this._patientRepository,
    this._roomRepository,
    this._staffRepository,
    this._storageService,
  );

  Future<Patient> registerPatient({
    required String name,
    required int age,
    required String gender,
    required String contact,
  }) async {
    final patient = Patient(
      id: _uuid.v4(),
      name: name,
      age: age,
      gender: gender,
      contact: contact,
    );
    await _patientRepository.add(patient);
    await savePatients();
    return patient;
  }

  Future<void> checkInPatient({
    required String patientId,
    required String roomId,
  }) async {
    final patient = await _patientRepository.getById(patientId);
    if (patient == null) {
      throw Exception('Patient not found');
    }

    final isAvailable = await _roomRepository.isRoomAvailable(roomId);
    if (!isAvailable) {
      throw Exception('Room is not available');
    }

    if (patient.isAdmitted) {
      throw Exception('Patient is already admitted');
    }

    patient.currentRoom = roomId;
    patient.isAdmitted = true;
    await _roomRepository.assignPatient(roomId, patientId);
    await _patientRepository.update(patient);
    await savePatients();
  }

  Future<void> checkOutPatient(String patientId) async {
    final patient = await _patientRepository.getById(patientId);
    if (patient == null) {
      throw Exception('Patient not found');
    }

    if (!patient.isAdmitted) {
      throw Exception('Patient is not currently admitted');
    }

    final roomId = patient.currentRoom!;
    patient.currentRoom = null;
    patient.isAdmitted = false;

    await _roomRepository.removePatient(roomId, patientId);
    await _patientRepository.update(patient);
    await savePatients();
  }

  Future<void> addMedicalRecord({
    required String patientId,
    required String doctorId,
    required String diagnosis,
    required String treatment,
    String? prescription,
    List<String>? notes,
  }) async {
    final patient = await _patientRepository.getById(patientId);
    if (patient == null) {
      throw Exception('Patient not found');
    }

    final isValidStaff = await _staffRepository.isValidStaff(doctorId);
    if (!isValidStaff) {
      throw Exception('Invalid doctor ID');
    }

    final doctorName = await _staffRepository.getDoctorName(doctorId);
    if (doctorName == null) {
      throw Exception('Doctor information not found');
    }

    final medicalRecord = MedicalRecord(
      id: _uuid.v4(),
      patientId: patientId,
      doctorId: doctorId,
      doctorName: doctorName,
      date: DateTime.now(),
      diagnosis: diagnosis,
      treatment: treatment,
      prescription: prescription,
      notes: notes,
    );

    patient.medicalRecords.add(medicalRecord);
    await _patientRepository.update(patient);
    await savePatients();
  }

  Future<List<Patient>> searchPatients(String name) async {
    if (name.isEmpty) {
      return await _patientRepository.getAll();
    }
    return await _patientRepository.search(name);
  }

  Future<List<Patient>> getCurrentlyAdmitted() async {
    return await _patientRepository.getCurrentlyAdmitted();
  }

  // Load and save patient data
  Future<void> loadPatients() async {
    try {
      final patients = await _storageService.loadPatients();
      for (var patient in patients) {
        await _patientRepository.add(patient);
      }
    } catch (e) {
      print('Error loading patients: $e');
    }
  }

  Future<void> savePatients() async {
    try {
      final patients = await _patientRepository.getAll();
      await _storageService.savePatients(patients);
    } catch (e) {
      print('Error saving patients: $e');
    }
  }
}