// AI generated
import '../domain/appointment.dart';

abstract class AppointmentRepository {
  Future<Appointment?> findById(String id);
  Future<List<Appointment>> findAll();
  Future<List<Appointment>> findByDoctor(String doctorId);
  Future<List<Appointment>> findByPatient(String patientId);
  Future<List<Appointment>> findByDateRange(DateTime start, DateTime end);
  Future<void> save(Appointment appointment);
  Future<void> delete(String id);
  Future<List<Appointment>> findUpcoming();
  Future<List<Appointment>> findByStatus(AppointmentStatus status);
}