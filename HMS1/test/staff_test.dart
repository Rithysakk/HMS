// AI generated
import 'package:test/test.dart';
import '../lib/domain/staff.dart';

void main() {
  group('Staff Management Tests', () {
    late Doctor doctor;
    late Nurse nurse;
    late Admin admin;

    setUp(() {
      doctor = Doctor(
        id: 'D1',
        name: 'Dr. Smith',
        age: 45,
        specialization: 'Cardiology',
      );

      nurse = Nurse(
        id: 'N1',
        name: 'Jane Doe',
        age: 30,
        department: 'Emergency',
      );

      admin = Admin(
        id: 'A1',
        name: 'John Admin',
        age: 35,
        department: 'Operations',
      );
    });

    test('should create staff with correct roles', () {
      expect(doctor.role, equals('Doctor'));
      expect(nurse.role, equals('Nurse'));
      expect(admin.role, equals('Admin'));
    });

    test('should manage doctor patient assignments', () {
      doctor.assignPatient('P1');
      doctor.assignPatient('P2');
      
      expect(doctor.assignedPatientIds.length, equals(2));
      expect(doctor.assignedPatientIds.contains('P1'), isTrue);
      
      doctor.removePatient('P1');
      expect(doctor.assignedPatientIds.length, equals(1));
      expect(doctor.assignedPatientIds.contains('P1'), isFalse);
    });

    test('should manage nurse patient assignments', () {
      nurse.assignPatient('P1');
      nurse.assignPatient('P2');
      
      expect(nurse.assignedPatientIds.length, equals(2));
      expect(nurse.assignedPatientIds.contains('P1'), isTrue);
      
      nurse.removePatient('P1');
      expect(nurse.assignedPatientIds.length, equals(1));
      expect(nurse.assignedPatientIds.contains('P1'), isFalse);
    });

    test('should manage work schedule', () {
      var date = DateTime(2024, 1, 1);
      var startTime = DateTime(2024, 1, 1, 9, 0);
      var endTime = DateTime(2024, 1, 1, 17, 0);
      
      doctor.addShift(date, startTime, endTime);
      
      expect(doctor.workSchedule.containsKey(date), isTrue);
      expect(doctor.isAvailable(date, DateTime(2024, 1, 1, 8, 0)), isTrue);
      expect(doctor.isAvailable(date, DateTime(2024, 1, 1, 10, 0)), isFalse);
      expect(doctor.isAvailable(date, DateTime(2024, 1, 1, 18, 0)), isTrue);
    });

    test('should validate staff properties', () {
      expect(doctor.specialization, equals('Cardiology'));
      expect(nurse.department, equals('Emergency'));
      expect(admin.department, equals('Operations'));
    });
  });
}