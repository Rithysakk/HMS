// AI generated
abstract class Staff {
  final String id;
  final String name;
  final int age;
  final String role;
  Map<DateTime, List<DateTime>> workSchedule; // Map of date to shift times

  Staff({
    required this.id,
    required this.name, 
    required this.age,
    required this.role,
    Map<DateTime, List<DateTime>>? workSchedule,
  }) : workSchedule = workSchedule ?? {};

  void addShift(DateTime date, DateTime startTime, DateTime endTime) {
    workSchedule[date] = [startTime, endTime];
  }

  bool isAvailable(DateTime date, DateTime time) {
    if (!workSchedule.containsKey(date)) return true;
    var shift = workSchedule[date]!;
    return time.isBefore(shift[0]) || time.isAfter(shift[1]);
  }
}

class Doctor extends Staff {
  final String specialization;
  final List<String> assignedPatientIds;

  Doctor({
    required String id,
    required String name,
    required int age,
    required this.specialization,
    List<String>? assignedPatientIds,
    Map<DateTime, List<DateTime>>? workSchedule,
  }) : assignedPatientIds = assignedPatientIds ?? [],
       super(
         id: id,
         name: name,
         age: age,
         role: 'Doctor',
         workSchedule: workSchedule,
       );

  void assignPatient(String patientId) {
    if (!assignedPatientIds.contains(patientId)) {
      assignedPatientIds.add(patientId);
    }
  }

  void removePatient(String patientId) {
    assignedPatientIds.remove(patientId);
  }
}

class Nurse extends Staff {
  final List<String> assignedPatientIds;
  final String department;

  Nurse({
    required String id,
    required String name,
    required int age,
    required this.department,
    List<String>? assignedPatientIds,
    Map<DateTime, List<DateTime>>? workSchedule,
  }) : assignedPatientIds = assignedPatientIds ?? [],
       super(
         id: id,
         name: name,
         age: age,
         role: 'Nurse',
         workSchedule: workSchedule,
       );

  void assignPatient(String patientId) {
    if (!assignedPatientIds.contains(patientId)) {
      assignedPatientIds.add(patientId);
    }
  }

  void removePatient(String patientId) {
    assignedPatientIds.remove(patientId);
  }
}

class Admin extends Staff {
  final String department;

  Admin({
    required String id,
    required String name,
    required int age,
    required this.department,
    Map<DateTime, List<DateTime>>? workSchedule,
  }) : super(
         id: id,
         name: name,
         age: age,
         role: 'Admin',
         workSchedule: workSchedule,
       );
}