// AI generated
import 'dart:io';

import '../lib/data/implementations/memory_staff_repository.dart';
import '../lib/data/implementations/memory_patient_repository.dart';
import '../lib/data/implementations/memory_room_repository.dart';
import '../lib/data/implementations/memory_appointment_repository.dart';
import '../lib/data/implementations/memory_prescription_repository.dart';

import '../lib/services/staff_service.dart';
import '../lib/services/patient_service.dart';
import '../lib/services/room_service.dart';
import '../lib/services/appointment_service.dart';
import '../lib/services/prescription_service.dart';

import '../lib/ui/controllers/staff_controller.dart';
import '../lib/ui/controllers/patient_controller.dart';
import '../lib/ui/controllers/room_controller.dart';
import '../lib/ui/controllers/appointment_controller.dart';
import '../lib/ui/controllers/prescription_controller.dart';

import '../lib/ui/console_menu.dart';

Future<void> main() async {
  // Initialize repositories
  final staffRepo = MemoryStaffRepository();
  final patientRepo = MemoryPatientRepository();
  final roomRepo = MemoryRoomRepository();
  final appointmentRepo = MemoryAppointmentRepository();
  final prescriptionRepo = MemoryPrescriptionRepository();

  // Initialize services
  final staffService = StaffService(staffRepo);
  final patientService = PatientService(patientRepo, roomRepo, staffRepo);
  final roomService = RoomService(roomRepo);
  final appointmentService = AppointmentService(appointmentRepo, staffRepo);
  final prescriptionService = PrescriptionService(prescriptionRepo, staffRepo);

  // Initialize controllers
  final staffController = StaffController(staffService);
  final patientController = PatientController(patientService);
  final roomController = RoomController(roomService);
  final appointmentController = AppointmentController(appointmentService);
  final prescriptionController = PrescriptionController(prescriptionService);

  var running = true;

  while (running) {
    print(ConsoleMenu.mainMenuOptions);
    stdout.write('Enter your choice (0-6): ');
    var choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        await handlePatientManagement(patientController);
        break;
      case '2':
        await handleStaffManagement(staffController);
        break;
      case '3':
        await handleRoomManagement(roomController);
        break;
      case '4':
        await handleAppointmentManagement(appointmentController);
        break;
      case '5':
        await handlePrescriptionManagement(prescriptionController);
        break;
      case '6':
        await showHospitalSummary(
          roomService,
          patientService,
          appointmentService,
          staffService,
        );
        break;
      case '0':
        running = false;
        print('Thank you for using the Hospital Management System!');
        break;
      default:
        print('Invalid choice. Please try again.');
    }
  }
}

Future<void> handlePatientManagement(PatientController controller) async {
  var running = true;
  while (running) {
    print(ConsoleMenu.patientMenuOptions);
    stdout.write('Enter your choice (0-8): ');
    var choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        await controller.registerNewPatient();
        break;
      case '2':
        await controller.checkInPatient();
        break;
      case '3':
        await controller.checkOutPatient();
        break;
      case '4':
        await controller.viewPatientDetails();
        break;
      case '5':
        await controller.addMedicalRecord();
        break;
      case '6':
        await controller.listAllPatients();
        break;
      case '7':
        await controller.viewCurrentlyAdmitted();
        break;
      case '8':
        await controller.viewAllPatientRecords();
        break;
      case '0':
        running = false;
        break;
      default:
        print('Invalid choice. Please try again.');
    }
  }
}

Future<void> handleStaffManagement(StaffController controller) async {
  var running = true;
  while (running) {
    print(ConsoleMenu.staffMenuOptions);
    stdout.write('Enter your choice (0-5): ');
    var choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        await controller.addNewStaff();
        break;
      case '2':
        await controller.assignStaffSchedule();
        break;
      case '3':
        await controller.viewStaffDetails();
        break;
      case '4':
        // TODO: Implement list all staff
        print('Feature not yet implemented');
        break;
      case '0':
        running = false;
        break;
      default:
        print('Invalid choice. Please try again.');
    }
  }
}

Future<void> handleRoomManagement(RoomController controller) async {
  var running = true;
  while (running) {
    print(ConsoleMenu.roomMenuOptions);
    stdout.write('Enter your choice (0-4): ');
    var choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        await controller.addNewRoom();
        break;
      case '2':
        await controller.viewRoomStatus();
        break;
      case '3':
        await controller.listAllRooms();
        break;
      case '4':
        await controller.findAvailableRooms();
        break;
      case '0':
        running = false;
        break;
      default:
        print('Invalid choice. Please try again.');
    }
  }
}

Future<void> handleAppointmentManagement(AppointmentController controller) async {
  var running = true;
  while (running) {
    print(ConsoleMenu.appointmentMenuOptions);
    stdout.write('Enter your choice (0-5): ');
    var choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        await controller.scheduleNewAppointment();
        break;
      case '2':
        await controller.cancelAppointment();
        break;
      case '3':
        await controller.rescheduleAppointment();
        break;
      case '4':
        await controller.viewAppointments();
        break;
      case '0':
        running = false;
        break;
      default:
        print('Invalid choice. Please try again.');
    }
  }
}

Future<void> handlePrescriptionManagement(PrescriptionController controller) async {
  var running = true;
  while (running) {
    print(ConsoleMenu.prescriptionMenuOptions);
    stdout.write('Enter your choice (0-5): ');
    var choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        await controller.createNewPrescription();
        break;
      case '2':
        await controller.viewPrescriptions();
        break;
      case '3':
        await controller.addMedicine();
        break;
      case '4':
        await controller.checkMedicineStock();
        break;
      case '5':
        await controller.recordMedicationAdministration();
        break;
      case '0':
        running = false;
        break;
      default:
        print('Invalid choice. Please try again.');
    }
  }
}

Future<void> showHospitalSummary(
  RoomService roomService,
  PatientService patientService,
  AppointmentService appointmentService,
  StaffService staffService,
) async {
  print('\nHospital Summary');
  print('--------------');

  // Room statistics
  final roomStats = await roomService.getRoomStatistics();
  print('\nRoom Statistics:');
  print('Total Rooms: ${roomStats["totalRooms"]}');
  print('Total Beds: ${roomStats["totalBeds"]}');
  print('Occupied Beds: ${roomStats["occupiedBeds"]}');
  print('Overall Occupancy: ${(roomStats["occupancyRate"] * 100).toStringAsFixed(1)}%');

  // Patient statistics
  final currentPatients = await patientService.getCurrentlyAdmitted();
  print('\nPatient Statistics:');
  print('Currently Admitted Patients: ${currentPatients.length}');

  // Appointment statistics
  final upcomingAppointments = await appointmentService.getUpcomingAppointments();
  print('\nAppointment Statistics:');
  print('Upcoming Appointments: ${upcomingAppointments.length}');

  // Staff statistics
  final doctors = await staffService.getDoctorsBySpecialization('');
  print('\nStaff Statistics:');
  print('Total Doctors: ${doctors.length}');

  print('\nPress Enter to continue...');
  stdin.readLineSync();
}