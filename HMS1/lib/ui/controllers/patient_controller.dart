// AI generated
import 'dart:io';
import '../../services/patient_service.dart';
import '../../models/patient.dart';

class PatientController {
  final PatientService _service;

  PatientController(this._service);

  Future<void> registerNewPatient() async {
    stdout.write('Enter patient name: ');
    final name = stdin.readLineSync() ?? '';
    
    stdout.write('Enter age: ');
    final age = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

    stdout.write('Enter gender (M/F): ');
    final gender = stdin.readLineSync()?.toUpperCase() ?? '';
    if (gender != 'M' && gender != 'F') {
      print('\nError: Invalid gender. Please enter M or F');
      return;
    }

    stdout.write('Enter contact number: ');
    final contact = stdin.readLineSync() ?? '';

    try {
      final patient = await _service.registerPatient(
        name: name,
        age: age,
        gender: gender,
        contact: contact,
      );
      print('\nPatient registered successfully! ID: ${patient.id}');
    } catch (e) {
      print('\nError: ${e.toString()}');
    }
  }

  Future<void> checkInPatient() async {
    stdout.write('Enter patient ID: ');
    final patientId = stdin.readLineSync() ?? '';
    
    stdout.write('Enter room number: ');
    final roomId = stdin.readLineSync() ?? '';

    try {
      await _service.checkInPatient(
        patientId: patientId,
        roomId: roomId,
      );
      print('\nPatient checked in successfully!');
    } catch (e) {
      print('\nError: ${e.toString()}');
    }
  }

  Future<void> checkOutPatient() async {
    stdout.write('Enter patient ID: ');
    final patientId = stdin.readLineSync() ?? '';

    try {
      await _service.checkOutPatient(patientId);
      print('\nPatient checked out successfully!');
    } catch (e) {
      print('\nError: ${e.toString()}');
    }
  }

  Future<void> viewPatientDetails() async {
    stdout.write('Enter patient ID or name: ');
    final search = stdin.readLineSync() ?? '';

    try {
      final patients = await _service.searchPatients(search);
      if (patients.isEmpty) {
        print('No patients found.');
        return;
      }

      for (var patient in patients) {
        _printPatientDetails(patient);
      }
    } catch (e) {
      print('\nError: ${e.toString()}');
    }
  }

  Future<void> viewCurrentlyAdmitted() async {
    try {
      final patients = await _service.getCurrentlyAdmitted();
      if (patients.isEmpty) {
        print('\nNo patients currently admitted.');
        return;
      }

      print('\nCurrently Admitted Patients');
      print('------------------------');
      for (var patient in patients) {
        _printPatientSummary(patient);
      }
    } catch (e) {
      print('\nError: ${e.toString()}');
    }
  }

  Future<void> viewAllPatientRecords() async {
    try {
      final patients = await _service.searchPatients('');
      if (patients.isEmpty) {
        print('\nNo patients found.');
        return;
      }

      print('\nAll Patient Records');
      print('-----------------');
      for (var patient in patients) {
        _printPatientDetails(patient);
        print('----------------------------------------');
      }
    } catch (e) {
      print('\nError: ${e.toString()}');
    }
  }

  Future<void> addMedicalRecord() async {
    stdout.write('Enter patient ID: ');
    final patientId = stdin.readLineSync() ?? '';

    print('\nAvailable doctor IDs:');
    print('DOC101 - Dr. Sopheap Meas (General Surgery)');
    print('DOC102 - Dr. Sarah Johnson (Cardiology)');
    print('DOC103 - Dr. Dara Pich (Endocrinology)');
    print('DOC104 - Dr. Emily Chen (Pediatrics)');
    print('DOC105 - Dr. Michael Wong (Internal Medicine)');
    print('DOC106 - Dr. Bopha Seng (Obstetrics & Gynecology)');
    stdout.write('\nEnter doctor ID: ');
    final doctorId = stdin.readLineSync() ?? '';

    stdout.write('Enter diagnosis: ');
    final diagnosis = stdin.readLineSync() ?? '';

    stdout.write('Enter treatment: ');
    final treatment = stdin.readLineSync() ?? '';

    stdout.write('Enter prescription (optional, press Enter to skip): ');
    final prescription = stdin.readLineSync();

    List<String> notes = [];
    print('Enter notes (one per line, press Enter twice to finish):');
    while (true) {
      final note = stdin.readLineSync() ?? '';
      if (note.isEmpty) break;
      notes.add(note);
    }

    try {
      await _service.addMedicalRecord(
        patientId: patientId,
        doctorId: doctorId,
        diagnosis: diagnosis,
        treatment: treatment,
        prescription: prescription?.isEmpty == true ? null : prescription,
        notes: notes.isEmpty ? null : notes,
      );
      print('\nMedical record added successfully!');
    } catch (e) {
      print('\nError: ${e.toString()}');
    }
  }

  Future<void> listAllPatients() async {
    try {
      final currentPatients = await _service.getCurrentlyAdmitted();
      print('\nCurrently Admitted Patients');
      print('------------------------');
      
      if (currentPatients.isEmpty) {
        print('No patients currently admitted.');
      } else {
        for (var patient in currentPatients) {
          _printPatientSummary(patient);
        }
      }
    } catch (e) {
      print('\nError: ${e.toString()}');
    }
  }

  void _printPatientDetails(Patient patient) {
    print('\nPatient Details');
    print('--------------');
    print('ID: ${patient.id}');
    print('Name: ${patient.name}');
    print('Age: ${patient.age}');
    print('Gender: ${patient.gender}');
    print('Contact: ${patient.contact}');
    print('Status: ${patient.isAdmitted ? "Admitted" : "Not Admitted"}');

    if (patient.isAdmitted && patient.currentRoom != null) {
      print('Current Room: ${patient.currentRoom}');
    }

    if (patient.medicalRecords.isNotEmpty) {
      print('\nMedical Records:');
      for (var record in patient.medicalRecords) {
        print('\nDate: ${record.date.toString()}');
        print('Diagnosis: ${record.diagnosis}');
        print('Treatment: ${record.treatment}');
        print('Doctor ID: ${record.doctorId}');
        if (record.prescription != null) {
          print('Prescription: ${record.prescription}');
        }
        if (record.notes.isNotEmpty) {
          print('Notes:');
          for (var note in record.notes) {
            print('  - $note');
          }
        }
      }
    }
  }

  void _printPatientSummary(Patient patient) {
    print('\nID: ${patient.id}');
    print('Name: ${patient.name}');
    print('Age: ${patient.age}');
    print('Room: ${patient.currentRoom ?? "Not admitted"}');
    print('Status: ${patient.isAdmitted ? "Admitted" : "Not Admitted"}');
  }
}