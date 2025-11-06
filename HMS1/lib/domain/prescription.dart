// AI generated
class Medicine {
  final String id;
  final String name;
  final String description;
  final double unitPrice;
  int stockQuantity;

  Medicine({
    required this.id,
    required this.name,
    required this.description,
    required this.unitPrice,
    required this.stockQuantity,
  });

  bool hasStock(int quantity) {
    return stockQuantity >= quantity;
  }

  bool removeFromStock(int quantity) {
    if (!hasStock(quantity)) return false;
    stockQuantity -= quantity;
    return true;
  }

  void addToStock(int quantity) {
    stockQuantity += quantity;
  }
}

class Prescription {
  final String id;
  final String patientId;
  final String doctorId;
  final DateTime issueDate;
  final DateTime expiryDate;
  final List<PrescriptionItem> items;
  bool isActive;

  Prescription({
    required this.id,
    required this.patientId,
    required this.doctorId,
    required this.issueDate,
    required this.expiryDate,
    List<PrescriptionItem>? items,
  })  : items = items ?? [],
        isActive = true {
    if (expiryDate.isBefore(issueDate)) {
      throw ArgumentError('Expiry date cannot be before issue date');
    }
  }

  void addItem(PrescriptionItem item) {
    if (!isActive) {
      throw Exception('Cannot modify an inactive prescription');
    }
    items.add(item);
  }

  void deactivate() {
    isActive = false;
  }

  bool isValid() {
    return isActive && DateTime.now().isBefore(expiryDate);
  }

  double calculateTotalCost() {
    return items.fold(0, (sum, item) => sum + (item.quantity * item.unitPrice));
  }
}

class PrescriptionItem {
  final String medicineId;
  final String medicineName;
  final int quantity;
  final String dosage;
  final String frequency;
  final double unitPrice;
  final String? instructions;

  PrescriptionItem({
    required this.medicineId,
    required this.medicineName,
    required this.quantity,
    required this.dosage,
    required this.frequency,
    required this.unitPrice,
    this.instructions,
  });

  double get totalCost => quantity * unitPrice;
}

class MedicationHistory {
  final String prescriptionId;
  final String medicineId;
  final DateTime administeredTime;
  final String administeringNurseId;
  final String? notes;

  MedicationHistory({
    required this.prescriptionId,
    required this.medicineId,
    required this.administeredTime,
    required this.administeringNurseId,
    this.notes,
  });
}