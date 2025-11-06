// AI generated
import '../appointment_repository.dart';
import '../../domain/appointment.dart';

class MemoryAppointmentRepository implements AppointmentRepository {
  final Map<String, Appointment> _appointments = {};

  @override
  Future<Appointment?> findById(String id) async {
    return _appointments[id];
  }

  @override
  Future<List<Appointment>> findAll() async {
    return _appointments.values.toList();
  }

  @override
  Future<List<Appointment>> findByDoctor(String doctorId) async {
    return _appointments.values
        .where((appointment) => appointment.doctorId == doctorId)
        .toList();
  }

  @override
  Future<List<Appointment>> findByPatient(String patientId) async {
    return _appointments.values
        .where((appointment) => appointment.patientId == patientId)
        .toList();
  }

  @override
  Future<List<Appointment>> findByDateRange(DateTime start, DateTime end) async {
    return _appointments.values
        .where((appointment) =>
            appointment.scheduledTime.isAfter(start) &&
            appointment.scheduledTime.isBefore(end))
        .toList();
  }

  @override
  Future<void> save(Appointment appointment) async {
    _appointments[appointment.id] = appointment;
  }

  @override
  Future<void> delete(String id) async {
    _appointments.remove(id);
  }

  @override
  Future<List<Appointment>> findUpcoming() async {
    final now = DateTime.now();
    return _appointments.values
        .where((appointment) =>
            appointment.status == AppointmentStatus.scheduled &&
            appointment.scheduledTime.isAfter(now))
        .toList();
  }

  @override
  Future<List<Appointment>> findByStatus(AppointmentStatus status) async {
    return _appointments.values
        .where((appointment) => appointment.status == status)
        .toList();
  }
}