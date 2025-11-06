// AI generated
import '../staff_repository.dart';
import '../../domain/staff.dart';

class MemoryStaffRepository implements StaffRepository {
  final Map<String, Staff> _staff = {};

  @override
  Future<Staff?> findById(String id) async {
    return _staff[id];
  }

  @override
  Future<List<Staff>> findAll() async {
    return _staff.values.toList();
  }

  @override
  Future<List<Doctor>> findAllDoctors() async {
    return _staff.values
        .whereType<Doctor>()
        .toList();
  }

  @override
  Future<List<Nurse>> findAllNurses() async {
    return _staff.values
        .whereType<Nurse>()
        .toList();
  }

  @override
  Future<List<Admin>> findAllAdmins() async {
    return _staff.values
        .whereType<Admin>()
        .toList();
  }

  @override
  Future<void> save(Staff staff) async {
    _staff[staff.id] = staff;
  }

  @override
  Future<void> delete(String id) async {
    _staff.remove(id);
  }

  @override
  Future<List<Doctor>> findDoctorsBySpecialization(String specialization) async {
    return _staff.values
        .whereType<Doctor>()
        .where((doctor) => doctor.specialization == specialization)
        .toList();
  }

  @override
  Future<List<Staff>> findByDepartment(String department) async {
    return _staff.values
        .where((staff) => 
          (staff is Nurse && staff.department == department) ||
          (staff is Admin && staff.department == department))
        .toList();
  }
}