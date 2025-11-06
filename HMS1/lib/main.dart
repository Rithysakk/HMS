import 'dart:io';
import 'services/patient_service.dart';
import 'services/data_storage_service.dart';
import 'repositories/patient_repository.dart';
import 'repositories/room_repository.dart';
import 'repositories/staff_repository.dart';

void main() async {
  late final PatientService patientService;

  try {
    // Initialize repositories and services
    final patientRepo = InMemoryPatientRepository();
    final roomRepo = InMemoryRoomRepository();
    final staffRepo = FileBasedStaffRepository();
    final storageService = DataStorageService();
    
    // Load doctor data
    await staffRepo.loadDoctors();

    print('Initializing system...');
    await storageService.initialize();
    
    // Initialize services
    patientService = PatientService(
      patientRepo,
      roomRepo,
      staffRepo,
      storageService,
    );

    // Load initial data
    print('Loading patient records...');
    await patientService.loadPatients();
    print('System ready.');
  } catch (e) {
    print('Error initializing system: $e');
    return;
  }

  while (true) {
    print('\nHospital Management System');
    print('1. Register New Patient');
    print('2. Check-in Patient');
    print('3. Check-out Patient');
    print('4. Add Medical Record');
    print('5. Search Patients');
    print('6. View Currently Admitted Patients');
    print('7. View All Patient Records');
    print('8. Exit');
    
    stdout.write('Enter your choice (1-8): ');
    final choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        await registerPatient(patientService);
        break;
      case '2':
        await checkInPatient(patientService);
        break;
      case '3':
        await checkOutPatient(patientService);
        break;
      case '4':
        await addMedicalRecord(patientService);
        break;
      case '5':
        await searchPatients(patientService);
        break;
      case '6':
        await viewAdmittedPatients(patientService);
        break;
      case '7':
        await viewAllPatientRecords(patientService);
        break;
      case '8':
        print('Thank you for using Hospital Management System');
        return;
      default:
        print('Invalid choice. Please try again.');
    }
  }
}

Future<void> registerPatient(PatientService service) async {
  stdout.write('Enter patient name: ');
  final name = stdin.readLineSync() ?? '';
  
  stdout.write('Enter patient age: ');
  final age = int.tryParse(stdin.readLineSync() ?? '') ?? 0;
  
  stdout.write('Enter patient gender (M/F): ');
  final gender = stdin.readLineSync() ?? '';
  
  stdout.write('Enter patient contact: ');
  final contact = stdin.readLineSync() ?? '';

  try {
    final patient = await service.registerPatient(
      name: name,
      age: age,
      gender: gender,
      contact: contact,
    );
    print('Patient registered successfully with ID: ${patient.id}');
  } catch (e) {
    print('Error registering patient: $e');
  }
}

Future<void> checkInPatient(PatientService service) async {
  stdout.write('Enter patient ID: ');
  final patientId = stdin.readLineSync() ?? '';
  
  stdout.write('Enter room number: ');
  final roomId = stdin.readLineSync() ?? '';

  try {
    await service.checkInPatient(
      patientId: patientId,
      roomId: roomId,
    );
    print('Patient checked in successfully');
  } catch (e) {
    print('Error checking in patient: $e');
  }
}

Future<void> checkOutPatient(PatientService service) async {
  stdout.write('Enter patient ID: ');
  final patientId = stdin.readLineSync() ?? '';

  try {
    await service.checkOutPatient(patientId);
    print('Patient checked out successfully');
  } catch (e) {
    print('Error checking out patient: $e');
  }
}

Future<void> addMedicalRecord(PatientService service) async {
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
    await service.addMedicalRecord(
      patientId: patientId,
      doctorId: doctorId,
      diagnosis: diagnosis,
      treatment: treatment,
      prescription: prescription?.isEmpty == true ? null : prescription,
      notes: notes.isEmpty ? null : notes,
    );
    print('Medical record added successfully');
  } catch (e) {
    print('Error adding medical record: $e');
  }
}

Future<void> searchPatients(PatientService service) async {
  stdout.write('Enter patient name to search: ');
  final name = stdin.readLineSync() ?? '';

  try {
    final patients = await service.searchPatients(name);
    if (patients.isEmpty) {
      print('No patients found');
      return;
    }

    print('\nFound patients:');
    for (final patient in patients) {
      print('ID: ${patient.id}');
      print('Name: ${patient.name}');
      print('Age: ${patient.age}');
      print('Gender: ${patient.gender}');
      print('Contact: ${patient.contact}');
      print('Room: ${patient.currentRoom ?? "Not admitted"}');
      print('Status: ${patient.isAdmitted ? "Admitted" : "Not admitted"}');
      print('Medical Records:');
      for (final record in patient.medicalRecords) {
        print('  - $record');
      }
      print('---');
    }
  } catch (e) {
    print('Error searching patients: $e');
  }
}

Future<void> viewAdmittedPatients(PatientService service) async {
  try {
    final patients = await service.getCurrentlyAdmitted();
    if (patients.isEmpty) {
      print('No patients currently admitted');
      return;
    }

    print('\nCurrently admitted patients:');
    for (final patient in patients) {
      print('ID: ${patient.id}');
      print('Name: ${patient.name}');
      print('Room: ${patient.currentRoom}');
      print('Age: ${patient.age}');
      print('Gender: ${patient.gender}');
      print('Contact: ${patient.contact}');
      print('Medical Records:');
      for (final record in patient.medicalRecords) {
        print('  - $record');
      }
      print('---');
    }
  } catch (e) {
    print('Error viewing admitted patients: $e');
  }
}

Future<void> viewAllPatientRecords(PatientService service) async {
  try {
    final patients = await service.searchPatients('');  // Empty string to get all patients
    if (patients.isEmpty) {
      print('No patient records found');
      return;
    }

    print('\nAll Patient Records:');
    print('===================');
    for (final patient in patients) {
      print('\nPatient Information:');
      print('------------------');
      print('ID: ${patient.id}');
      print('Name: ${patient.name}');
      print('Age: ${patient.age}');
      print('Gender: ${patient.gender}');
      print('Contact: ${patient.contact}');
      print('Status: ${patient.isAdmitted ? "Admitted" : "Not Admitted"}');
      print('Room: ${patient.currentRoom ?? "Not assigned"}');
      
      if (patient.medicalRecords.isNotEmpty) {
        print('\nMedical Records:');
        print('--------------');
        for (final record in patient.medicalRecords) {
          print('Date: ${record.date}');
          print('Doctor: ${record.doctorName} (${record.doctorId})');
          print('Diagnosis: ${record.diagnosis}');
          print('Treatment: ${record.treatment}');
          if (record.prescription != null) {
            print('Prescription: ${record.prescription}');
          }
          if (record.notes.isNotEmpty) {
            print('Notes:');
            for (var note in record.notes) {
              print('  - $note');
            }
          }
          print('');
        }
      }
      print('\n' + '='.padRight(50, '='));
    }
  } catch (e) {
    print('Error viewing patient records: $e');
  }
}