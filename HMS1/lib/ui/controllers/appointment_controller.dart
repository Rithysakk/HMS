// AI generated
import 'dart:io';
import '../../services/appointment_service.dart';
import '../../domain/appointment.dart';

class AppointmentController {
  final AppointmentService _service;

  AppointmentController(this._service);

  Future<void> scheduleNewAppointment() async {
    stdout.write('Enter patient ID: ');
    final patientId = stdin.readLineSync() ?? '';
    
    stdout.write('Enter doctor ID: ');
    final doctorId = stdin.readLineSync() ?? '';
    
    stdout.write('Enter date (YYYY-MM-DD): ');
    final dateStr = stdin.readLineSync() ?? '';
    
    stdout.write('Enter time (HH:mm): ');
    final timeStr = stdin.readLineSync() ?? '';

    stdout.write('Enter notes (optional, press Enter to skip): ');
    final notes = stdin.readLineSync();

    try {
      final scheduledTime = DateTime.parse('${dateStr}T${timeStr}:00');
      
      final appointment = await _service.scheduleAppointment(
        patientId: patientId,
        doctorId: doctorId,
        scheduledTime: scheduledTime,
        notes: notes,
      );
      
      print('\nAppointment scheduled successfully!');
      _printAppointmentDetails(appointment);
    } catch (e) {
      print('\nError: ${e.toString()}');
    }
  }

  Future<void> cancelAppointment() async {
    stdout.write('Enter appointment ID: ');
    final appointmentId = stdin.readLineSync() ?? '';
    
    stdout.write('Enter reason for cancellation (optional): ');
    final reason = stdin.readLineSync();

    try {
      await _service.cancelAppointment(appointmentId, reason: reason);
      print('\nAppointment cancelled successfully!');
    } catch (e) {
      print('\nError: ${e.toString()}');
    }
  }

  Future<void> rescheduleAppointment() async {
    stdout.write('Enter appointment ID: ');
    final appointmentId = stdin.readLineSync() ?? '';
    
    stdout.write('Enter new date (YYYY-MM-DD): ');
    final dateStr = stdin.readLineSync() ?? '';
    
    stdout.write('Enter new time (HH:mm): ');
    final timeStr = stdin.readLineSync() ?? '';
    
    stdout.write('Enter reason for rescheduling (optional): ');
    final reason = stdin.readLineSync();

    try {
      final newTime = DateTime.parse('${dateStr}T${timeStr}:00');
      
      final appointment = await _service.rescheduleAppointment(
        appointmentId,
        newTime,
        reason: reason,
      );
      
      print('\nAppointment rescheduled successfully!');
      _printAppointmentDetails(appointment);
    } catch (e) {
      print('\nError: ${e.toString()}');
    }
  }

  Future<void> viewAppointments() async {
    print('\nView Appointments');
    print('1. View by Doctor');
    print('2. View by Patient');
    print('3. View all upcoming appointments');
    print('0. Back');

    stdout.write('Enter your choice (0-3): ');
    final choice = stdin.readLineSync();

    try {
      switch (choice) {
        case '1':
          await _viewDoctorAppointments();
          break;
        case '2':
          await _viewPatientAppointments();
          break;
        case '3':
          await _viewUpcomingAppointments();
          break;
        case '0':
          return;
        default:
          print('Invalid choice');
      }
    } catch (e) {
      print('\nError: ${e.toString()}');
    }
  }

  Future<void> _viewDoctorAppointments() async {
    stdout.write('Enter doctor ID: ');
    final doctorId = stdin.readLineSync() ?? '';

    final appointments = await _service.getDoctorAppointments(doctorId);
    _printAppointmentList('Doctor\'s Appointments', appointments);
  }

  Future<void> _viewPatientAppointments() async {
    stdout.write('Enter patient ID: ');
    final patientId = stdin.readLineSync() ?? '';

    final appointments = await _service.getPatientAppointments(patientId);
    _printAppointmentList('Patient\'s Appointments', appointments);
  }

  Future<void> _viewUpcomingAppointments() async {
    final appointments = await _service.getUpcomingAppointments();
    _printAppointmentList('Upcoming Appointments', appointments);
  }

  void _printAppointmentList(String title, List<Appointment> appointments) {
    print('\n$title');
    print('-' * title.length);

    if (appointments.isEmpty) {
      print('No appointments found.');
      return;
    }

    for (var appointment in appointments) {
      _printAppointmentDetails(appointment);
    }
  }

  void _printAppointmentDetails(Appointment appointment) {
    print('\nAppointment ID: ${appointment.id}');
    print('Patient ID: ${appointment.patientId}');
    print('Doctor ID: ${appointment.doctorId}');
    print('Scheduled Time: ${appointment.scheduledTime}');
    print('Status: ${appointment.status.toString().split('.').last}');
    if (appointment.notes != null) {
      print('Notes: ${appointment.notes}');
    }
  }
}