// AI generated
import 'package:test/test.dart';
import '../lib/domain/appointment.dart';

void main() {
  group('Appointment Scheduling Tests', () {
    late AppointmentScheduler scheduler;
    
    setUp(() {
      scheduler = AppointmentScheduler();
    });

    test('should schedule appointment when time slot is available', () {
      var appointment = Appointment(
        id: '1',
        patientId: 'P1',
        doctorId: 'D1',
        scheduledTime: DateTime(2024, 1, 1, 10, 0),
      );

      scheduler.scheduleAppointment(appointment);
      var doctorAppointments = scheduler.getDoctorAppointments('D1');
      
      expect(doctorAppointments.length, equals(1));
      expect(doctorAppointments.first.id, equals('1'));
    });

    test('should throw exception when scheduling in occupied time slot', () {
      var appointment1 = Appointment(
        id: '1',
        patientId: 'P1',
        doctorId: 'D1',
        scheduledTime: DateTime(2024, 1, 1, 10, 0),
      );

      var appointment2 = Appointment(
        id: '2',
        patientId: 'P2',
        doctorId: 'D1',
        scheduledTime: DateTime(2024, 1, 1, 10, 0),
      );

      scheduler.scheduleAppointment(appointment1);
      
      expect(
        () => scheduler.scheduleAppointment(appointment2),
        throwsException,
      );
    });

    test('should allow scheduling at different times for same doctor', () {
      var appointment1 = Appointment(
        id: '1',
        patientId: 'P1',
        doctorId: 'D1',
        scheduledTime: DateTime(2024, 1, 1, 10, 0),
      );

      var appointment2 = Appointment(
        id: '2',
        patientId: 'P2',
        doctorId: 'D1',
        scheduledTime: DateTime(2024, 1, 1, 11, 0),
      );

      scheduler.scheduleAppointment(appointment1);
      scheduler.scheduleAppointment(appointment2);
      
      var doctorAppointments = scheduler.getDoctorAppointments('D1');
      expect(doctorAppointments.length, equals(2));
    });
  });
}