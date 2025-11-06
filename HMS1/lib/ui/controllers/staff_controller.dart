// AI generated
import 'dart:io';
import '../../services/staff_service.dart';
import '../../domain/staff.dart';

class StaffController {
  final StaffService _service;

  StaffController(this._service);

  Future<void> addNewStaff() async {
    print('\nAdd New Staff');
    print('------------');
    print('1. Add Doctor');
    print('2. Add Nurse');
    print('3. Add Admin');
    print('0. Back');

    stdout.write('Enter your choice (0-3): ');
    final choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        await _addDoctor();
        break;
      case '2':
        await _addNurse();
        break;
      case '3':
        await _addAdmin();
        break;
      case '0':
        return;
      default:
        print('Invalid choice');
    }
  }

  Future<void> _addDoctor() async {
    stdout.write('Enter doctor name: ');
    final name = stdin.readLineSync() ?? '';
    
    stdout.write('Enter age: ');
    final age = int.tryParse(stdin.readLineSync() ?? '') ?? 0;
    
    stdout.write('Enter specialization: ');
    final specialization = stdin.readLineSync() ?? '';

    try {
      final doctor = await _service.addDoctor(
        name: name,
        age: age,
        specialization: specialization,
      );
      print('\nDoctor added successfully! ID: ${doctor.id}');
    } catch (e) {
      print('\nError: ${e.toString()}');
    }
  }

  Future<void> _addNurse() async {
    stdout.write('Enter nurse name: ');
    final name = stdin.readLineSync() ?? '';
    
    stdout.write('Enter age: ');
    final age = int.tryParse(stdin.readLineSync() ?? '') ?? 0;
    
    stdout.write('Enter department: ');
    final department = stdin.readLineSync() ?? '';

    try {
      final nurse = await _service.addNurse(
        name: name,
        age: age,
        department: department,
      );
      print('\nNurse added successfully! ID: ${nurse.id}');
    } catch (e) {
      print('\nError: ${e.toString()}');
    }
  }

  Future<void> _addAdmin() async {
    stdout.write('Enter admin name: ');
    final name = stdin.readLineSync() ?? '';
    
    stdout.write('Enter age: ');
    final age = int.tryParse(stdin.readLineSync() ?? '') ?? 0;
    
    stdout.write('Enter department: ');
    final department = stdin.readLineSync() ?? '';

    try {
      final admin = await _service.addAdmin(
        name: name,
        age: age,
        department: department,
      );
      print('\nAdmin added successfully! ID: ${admin.id}');
    } catch (e) {
      print('\nError: ${e.toString()}');
    }
  }

  Future<void> assignStaffSchedule() async {
    stdout.write('Enter staff ID: ');
    final staffId = stdin.readLineSync() ?? '';

    stdout.write('Enter date (YYYY-MM-DD): ');
    final dateStr = stdin.readLineSync() ?? '';

    stdout.write('Enter shift start time (HH:mm): ');
    final startStr = stdin.readLineSync() ?? '';

    stdout.write('Enter shift end time (HH:mm): ');
    final endStr = stdin.readLineSync() ?? '';

    try {
      final date = DateTime.parse(dateStr);
      final startTime = DateTime.parse('${dateStr}T${startStr}:00');
      final endTime = DateTime.parse('${dateStr}T${endStr}:00');

      await _service.assignShift(staffId, date, startTime, endTime);
      print('\nShift assigned successfully!');
    } catch (e) {
      print('\nError: ${e.toString()}');
    }
  }

  Future<void> viewStaffDetails() async {
    stdout.write('Enter staff ID: ');
    final staffId = stdin.readLineSync() ?? '';

    try {
      final staff = await _service.findStaffById(staffId);
      if (staff != null) {
        _printStaffDetails(staff);
      } else {
        print('Staff not found.');
      }
    } catch (e) {
      print('\nError: ${e.toString()}');
    }
  }

  void _printStaffDetails(Staff staff) {
    print('\nStaff Details');
    print('------------');
    print('ID: ${staff.id}');
    print('Name: ${staff.name}');
    print('Age: ${staff.age}');
    print('Role: ${staff.role}');

    if (staff is Doctor) {
      print('Specialization: ${staff.specialization}');
      print('Assigned Patients: ${staff.assignedPatientIds.join(", ")}');
    } else if (staff is Nurse) {
      print('Department: ${staff.department}');
      print('Assigned Patients: ${staff.assignedPatientIds.join(", ")}');
    } else if (staff is Admin) {
      print('Department: ${staff.department}');
    }

    if (staff.workSchedule.isNotEmpty) {
      print('\nWork Schedule:');
      for (var entry in staff.workSchedule.entries) {
        final date = entry.key;
        final shift = entry.value;
        print('${date.toString().split(" ")[0]}: '
            '${shift[0].hour}:${shift[0].minute.toString().padLeft(2, "0")} - '
            '${shift[1].hour}:${shift[1].minute.toString().padLeft(2, "0")}');
      }
    }
  }
}