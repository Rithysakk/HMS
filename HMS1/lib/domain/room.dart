// AI generated
class Bed {
  final String id;
  bool isOccupied;
  String? patientId;

  Bed({
    required this.id,
    this.isOccupied = false,
    this.patientId,
  });

  bool assign(String newPatientId) {
    if (isOccupied) return false;
    patientId = newPatientId;
    isOccupied = true;
    return true;
  }

  void release() {
    patientId = null;
    isOccupied = false;
  }
}

class Room {
  final String roomNumber;
  final int capacity;
  final List<Bed> beds;

  Room({
    required this.roomNumber,
    required this.capacity,
  }) : beds = List.generate(
         capacity,
         (index) => Bed(id: '${roomNumber}_${index + 1}'),
       );

  bool hasVacancy() {
    return beds.any((bed) => !bed.isOccupied);
  }

  Bed? getAvailableBed() {
    return beds.firstWhere(
      (bed) => !bed.isOccupied,
      orElse: () => throw Exception('No available beds in room $roomNumber'),
    );
  }

  bool assignPatient(String patientId) {
    try {
      var bed = getAvailableBed();
      return bed?.assign(patientId) ?? false;
    } catch (e) {
      return false;
    }
  }

  void releasePatient(String patientId) {
    var bed = beds.firstWhere(
      (bed) => bed.patientId == patientId,
      orElse: () => throw Exception('Patient not found in room $roomNumber'),
    );
    bed.release();
  }

  int getOccupiedBedCount() {
    return beds.where((bed) => bed.isOccupied).length;
  }

  double getOccupancyRate() {
    return getOccupiedBedCount() / capacity;
  }
}