// AI generated
import '../domain/appointment.dart';
import '../data/appointment_repository.dart';
import '../data/staff_repository.dart';
import '../domain/staff.dart';
import 'package:uuid/uuid.dart';

class AppointmentService {
  final AppointmentRepository _appointmentRepository;
  final StaffRepository _staffRepository;
  final _uuid = const Uuid();
  final _scheduler = AppointmentScheduler();

  AppointmentService(this._appointmentRepository, this._staffRepository);

  Future<Appointment> scheduleAppointment({
    required String patientId,
    required String doctorId,
    required DateTime scheduledTime,
    String? notes,
  }) async {
    final doctor = await _staffRepository.findById(doctorId);
    if (doctor == null || doctor is! Doctor) {
      throw Exception('Doctor not found');
    }

    if (!doctor.isAvailable(scheduledTime.date, scheduledTime)) {
      throw Exception('Doctor is not available at this time');
    }

    final appointment = Appointment(
      id: _uuid.v4(),
      patientId: patientId,
      doctorId: doctorId,
      scheduledTime: scheduledTime,
      notes: notes,
    );

    try {
      _scheduler.scheduleAppointment(appointment);
      await _appointmentRepository.save(appointment);
      return appointment;
    } catch (e) {
      throw Exception('Time slot is already booked');
    }
  }

  Future<void> cancelAppointment(String appointmentId, {String? reason}) async {
    final appointment = await _appointmentRepository.findById(appointmentId);
    if (appointment == null) {
      throw Exception('Appointment not found');
    }

    appointment.cancel(cancellationNotes: reason);
    await _appointmentRepository.save(appointment);
  }

  Future<Appointment> rescheduleAppointment(
    String appointmentId,
    DateTime newTime, {
    String? reason,
  }) async {
    final appointment = await _appointmentRepository.findById(appointmentId);
    if (appointment == null) {
      throw Exception('Appointment not found');
    }

    final doctor = await _staffRepository.findById(appointment.doctorId);
    if (doctor == null || doctor is! Doctor) {
      throw Exception('Doctor not found');
    }

    if (!doctor.isAvailable(newTime.date, newTime)) {
      throw Exception('Doctor is not available at this time');
    }

    if (!_scheduler.isTimeSlotAvailable(doctor.id, newTime)) {
      throw Exception('Time slot is already booked');
    }

    appointment.reschedule(newTime, rescheduleNotes: reason);
    await _appointmentRepository.save(appointment);
    return appointment;
  }

  Future<List<Appointment>> getDoctorAppointments(String doctorId) async {
    return _appointmentRepository.findByDoctor(doctorId);
  }

  Future<List<Appointment>> getPatientAppointments(String patientId) async {
    return _appointmentRepository.findByPatient(patientId);
  }

  Future<List<Appointment>> getUpcomingAppointments() async {
    return _appointmentRepository.findUpcoming();
  }

  Future<List<Appointment>> getAppointmentsByDateRange(
    DateTime start,
    DateTime end,
  ) async {
    return _appointmentRepository.findByDateRange(start, end);
  }
}

extension on DateTime {
  DateTime get date => DateTime(year, month, day);
}