// AI generated
import '../domain/staff.dart';

abstract class StaffRepository {
  Future<Staff?> findById(String id);
  Future<List<Staff>> findAll();
  Future<List<Doctor>> findAllDoctors();
  Future<List<Nurse>> findAllNurses();
  Future<List<Admin>> findAllAdmins();
  Future<void> save(Staff staff);
  Future<void> delete(String id);
  Future<List<Doctor>> findDoctorsBySpecialization(String specialization);
  Future<List<Staff>> findByDepartment(String department);
}