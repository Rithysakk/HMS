// AI generated
import '../domain/staff.dart';
import '../data/staff_repository.dart';
import 'package:uuid/uuid.dart';

class StaffService {
  final StaffRepository _repository;
  final _uuid = const Uuid();

  StaffService(this._repository);

  Future<Doctor> addDoctor({
    required String name,
    required int age,
    required String specialization,
  }) async {
    final doctor = Doctor(
      id: _uuid.v4(),
      name: name,
      age: age,
      specialization: specialization,
    );
    await _repository.save(doctor);
    return doctor;
  }

  Future<Nurse> addNurse({
    required String name,
    required int age,
    required String department,
  }) async {
    final nurse = Nurse(
      id: _uuid.v4(),
      name: name,
      age: age,
      department: department,
    );
    await _repository.save(nurse);
    return nurse;
  }

  Future<Admin> addAdmin({
    required String name,
    required int age,
    required String department,
  }) async {
    final admin = Admin(
      id: _uuid.v4(),
      name: name,
      age: age,
      department: department,
    );
    await _repository.save(admin);
    return admin;
  }

  Future<void> assignShift(String staffId, DateTime date, DateTime startTime, DateTime endTime) async {
    final staff = await _repository.findById(staffId);
    if (staff == null) {
      throw Exception('Staff not found');
    }
    
    staff.addShift(date, startTime, endTime);
    await _repository.save(staff);
  }

  Future<List<Doctor>> findAvailableDoctors(DateTime dateTime) async {
    final doctors = await _repository.findAllDoctors();
    return doctors.where((doctor) => doctor.isAvailable(dateTime.date, dateTime)).toList();
  }

  Future<void> assignPatientToDoctor(String doctorId, String patientId) async {
    final staff = await _repository.findById(doctorId);
    if (staff == null || staff is! Doctor) {
      throw Exception('Doctor not found');
    }
    
    staff.assignPatient(patientId);
    await _repository.save(staff);
  }

  Future<List<Doctor>> getDoctorsBySpecialization(String specialization) async {
    return _repository.findDoctorsBySpecialization(specialization);
  }

  Future<Staff?> findStaffById(String id) async {
    return _repository.findById(id);
  }
}

extension on DateTime {
  DateTime get date => DateTime(year, month, day);
}