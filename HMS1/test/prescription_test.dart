// AI generated
import 'package:test/test.dart';
import '../lib/domain/prescription.dart';

void main() {
  group('Prescription Tests', () {
    late Prescription prescription;
    late PrescriptionItem item;
    late Medicine medicine;

    setUp(() {
      medicine = Medicine(
        id: 'M1',
        name: 'Test Medicine',
        description: 'Test Description',
        unitPrice: 10.0,
        stockQuantity: 100,
      );

      item = PrescriptionItem(
        medicineId: medicine.id,
        medicineName: medicine.name,
        quantity: 30,
        dosage: '1 tablet',
        frequency: 'twice daily',
        unitPrice: medicine.unitPrice,
        instructions: 'Take with food',
      );

      prescription = Prescription(
        id: 'P1',
        patientId: 'PAT1',
        doctorId: 'DOC1',
        issueDate: DateTime.now(),
        expiryDate: DateTime.now().add(Duration(days: 30)),
      );
    });

    test('should create valid prescription', () {
      expect(prescription.isActive, isTrue);
      expect(prescription.isValid(), isTrue);
      expect(prescription.items.isEmpty, isTrue);
    });

    test('should add prescription items', () {
      prescription.addItem(item);
      expect(prescription.items.length, equals(1));
      expect(prescription.calculateTotalCost(), equals(300.0)); // 30 * 10.0
    });

    test('should validate medicine stock', () {
      expect(medicine.hasStock(50), isTrue);
      expect(medicine.hasStock(150), isFalse);
      
      expect(medicine.removeFromStock(30), isTrue);
      expect(medicine.stockQuantity, equals(70));
      
      medicine.addToStock(20);
      expect(medicine.stockQuantity, equals(90));
    });

    test('should handle prescription expiry', () {
      var expiredPrescription = Prescription(
        id: 'P2',
        patientId: 'PAT1',
        doctorId: 'DOC1',
        issueDate: DateTime.now().subtract(Duration(days: 60)),
        expiryDate: DateTime.now().subtract(Duration(days: 30)),
      );

      expect(expiredPrescription.isValid(), isFalse);
    });

    test('should deactivate prescription', () {
      prescription.deactivate();
      expect(prescription.isActive, isFalse);
      expect(prescription.isValid(), isFalse);
      expect(() => prescription.addItem(item), throwsException);
    });
  });
}