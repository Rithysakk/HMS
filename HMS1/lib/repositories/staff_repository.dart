import 'dart:convert';
import 'dart:io';

abstract class IStaffRepository {
  Future<bool> isValidStaff(String staffId);
  Future<String?> getDoctorName(String doctorId);
  Future<void> loadDoctors();
}

class FileBasedStaffRepository implements IStaffRepository {
  static const String doctorsFile = 'data/doctors.json';
  final Map<String, String> _doctors = {};

  @override
  Future<bool> isValidStaff(String staffId) async {
    if (_doctors.isEmpty) {
      await loadDoctors();
    }
    return _doctors.containsKey(staffId);
  }

  @override
  Future<String?> getDoctorName(String doctorId) async {
    if (_doctors.isEmpty) {
      await loadDoctors();
    }
    return _doctors[doctorId];
  }

  @override
  Future<void> loadDoctors() async {
    try {
      final file = File(doctorsFile);
      if (await file.exists()) {
        final contents = await file.readAsString();
        final data = jsonDecode(contents) as List;
        
        _doctors.clear();
        for (var doctor in data) {
          _doctors[doctor['id'] as String] = doctor['name'] as String;
        }
      }
    } catch (e) {
      print('Error loading doctors: $e');
    }
  }
}