// AI generated
import 'dart:io';
import '../../services/prescription_service.dart';
import '../../domain/prescription.dart';

class PrescriptionController {
  final PrescriptionService _service;

  PrescriptionController(this._service);

  Future<void> createNewPrescription() async {
    stdout.write('Enter patient ID: ');
    final patientId = stdin.readLineSync() ?? '';
    
    stdout.write('Enter doctor ID: ');
    final doctorId = stdin.readLineSync() ?? '';
    
    stdout.write('Enter expiry date (YYYY-MM-DD): ');
    final dateStr = stdin.readLineSync() ?? '';

    try {
      final expiryDate = DateTime.parse(dateStr);
      final prescription = await _service.createPrescription(
        patientId: patientId,
        doctorId: doctorId,
        expiryDate: expiryDate,
      );

      print('\nPrescription created successfully!');
      print('Prescription ID: ${prescription.id}');
      
      await _addMedicines(prescription.id);
    } catch (e) {
      print('\nError: ${e.toString()}');
    }
  }

  Future<void> _addMedicines(String prescriptionId) async {
    var addingMedicines = true;
    while (addingMedicines) {
      print('\nAdd Medicine to Prescription');
      print('1. Add medicine');
      print('0. Finish');

      stdout.write('Enter your choice (0-1): ');
      final choice = stdin.readLineSync();

      switch (choice) {
        case '1':
          await _addMedicineToPrescription(prescriptionId);
          break;
        case '0':
          addingMedicines = false;
          break;
        default:
          print('Invalid choice');
      }
    }
  }

  Future<void> _addMedicineToPrescription(String prescriptionId) async {
    await _displayAvailableMedicines();
    
    stdout.write('Enter medicine ID: ');
    final medicineId = stdin.readLineSync() ?? '';
    
    stdout.write('Enter quantity: ');
    final quantity = int.tryParse(stdin.readLineSync() ?? '') ?? 0;
    
    stdout.write('Enter dosage (e.g., "1 tablet"): ');
    final dosage = stdin.readLineSync() ?? '';
    
    stdout.write('Enter frequency (e.g., "twice daily"): ');
    final frequency = stdin.readLineSync() ?? '';
    
    stdout.write('Enter special instructions (optional): ');
    final instructions = stdin.readLineSync();

    try {
      await _service.addPrescriptionItem(
        prescriptionId: prescriptionId,
        medicineId: medicineId,
        quantity: quantity,
        dosage: dosage,
        frequency: frequency,
        instructions: instructions,
      );
      print('\nMedicine added successfully!');
    } catch (e) {
      print('\nError: ${e.toString()}');
    }
  }

  Future<void> viewPrescriptions() async {
    stdout.write('Enter patient ID: ');
    final patientId = stdin.readLineSync() ?? '';

    try {
      final prescriptions = await _service.getPatientPrescriptions(patientId);
      if (prescriptions.isEmpty) {
        print('\nNo prescriptions found for this patient.');
        return;
      }

      for (var prescription in prescriptions) {
        _printPrescriptionDetails(prescription);
      }
    } catch (e) {
      print('\nError: ${e.toString()}');
    }
  }

  Future<void> addMedicine() async {
    stdout.write('Enter medicine name: ');
    final name = stdin.readLineSync() ?? '';
    
    stdout.write('Enter description: ');
    final description = stdin.readLineSync() ?? '';
    
    stdout.write('Enter unit price: ');
    final unitPrice = double.tryParse(stdin.readLineSync() ?? '') ?? 0.0;
    
    stdout.write('Enter initial stock quantity: ');
    final stockQuantity = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

    try {
      await _service.addMedicine(
        name: name,
        description: description,
        unitPrice: unitPrice,
        stockQuantity: stockQuantity,
      );
      print('\nMedicine added successfully!');
    } catch (e) {
      print('\nError: ${e.toString()}');
    }
  }

  Future<void> checkMedicineStock() async {
    try {
      final medicines = await _service.getAllMedicines();
      
      print('\nMedicine Stock');
      print('-------------');
      
      for (var medicine in medicines) {
        print('\nID: ${medicine.id}');
        print('Name: ${medicine.name}');
        print('Stock: ${medicine.stockQuantity}');
        print('Unit Price: \$${medicine.unitPrice.toStringAsFixed(2)}');
      }
    } catch (e) {
      print('\nError: ${e.toString()}');
    }
  }

  Future<void> recordMedicationAdministration() async {
    stdout.write('Enter prescription ID: ');
    final prescriptionId = stdin.readLineSync() ?? '';
    
    stdout.write('Enter medicine ID: ');
    final medicineId = stdin.readLineSync() ?? '';
    
    stdout.write('Enter nurse ID: ');
    final nurseId = stdin.readLineSync() ?? '';
    
    stdout.write('Enter notes (optional): ');
    final notes = stdin.readLineSync();

    try {
      await _service.recordMedicationAdministration(
        prescriptionId: prescriptionId,
        medicineId: medicineId,
        nurseId: nurseId,
        notes: notes,
      );
      print('\nMedication administration recorded successfully!');
    } catch (e) {
      print('\nError: ${e.toString()}');
    }
  }

  Future<void> _displayAvailableMedicines() async {
    final medicines = await _service.getAllMedicines();
    
    print('\nAvailable Medicines');
    print('------------------');
    
    for (var medicine in medicines) {
      print('ID: ${medicine.id}');
      print('Name: ${medicine.name}');
      print('Stock: ${medicine.stockQuantity}');
      print('Price: \$${medicine.unitPrice.toStringAsFixed(2)}');
      print('---');
    }
  }

  void _printPrescriptionDetails(Prescription prescription) {
    print('\nPrescription Details');
    print('-------------------');
    print('ID: ${prescription.id}');
    print('Patient ID: ${prescription.patientId}');
    print('Doctor ID: ${prescription.doctorId}');
    print('Issue Date: ${prescription.issueDate}');
    print('Expiry Date: ${prescription.expiryDate}');
    print('Status: ${prescription.isActive ? "Active" : "Inactive"}');
    print('Valid: ${prescription.isValid() ? "Yes" : "No"}');

    if (prescription.items.isNotEmpty) {
      print('\nPrescribed Medicines:');
      for (var item in prescription.items) {
        print('\nMedicine: ${item.medicineName}');
        print('Quantity: ${item.quantity}');
        print('Dosage: ${item.dosage}');
        print('Frequency: ${item.frequency}');
        if (item.instructions != null) {
          print('Instructions: ${item.instructions}');
        }
      }
      print('\nTotal Cost: \$${prescription.calculateTotalCost().toStringAsFixed(2)}');
    }
  }
}