// AI generated
enum AppointmentStatus {
  scheduled,
  completed,
  cancelled,
  rescheduled
}

class Appointment {
  final String id;
  final String patientId;
  final String doctorId;
  DateTime scheduledTime;
  DateTime? endTime;
  AppointmentStatus status;
  String? notes;

  Appointment({
    required this.id,
    required this.patientId,
    required this.doctorId,
    required this.scheduledTime,
    this.endTime,
    this.status = AppointmentStatus.scheduled,
    this.notes,
  });

  void complete({String? completionNotes}) {
    if (status != AppointmentStatus.scheduled) {
      throw Exception('Cannot complete a ${status.toString()} appointment');
    }
    status = AppointmentStatus.completed;
    endTime = DateTime.now();
    if (completionNotes != null) {
      notes = completionNotes;
    }
  }

  void cancel({String? cancellationNotes}) {
    if (status != AppointmentStatus.scheduled) {
      throw Exception('Cannot cancel a ${status.toString()} appointment');
    }
    status = AppointmentStatus.cancelled;
    if (cancellationNotes != null) {
      notes = cancellationNotes;
    }
  }

  void reschedule(DateTime newTime, {String? rescheduleNotes}) {
    if (status != AppointmentStatus.scheduled) {
      throw Exception('Cannot reschedule a ${status.toString()} appointment');
    }
    scheduledTime = newTime;
    status = AppointmentStatus.rescheduled;
    if (rescheduleNotes != null) {
      notes = rescheduleNotes;
    }
  }
}

class AppointmentScheduler {
  final Map<String, List<Appointment>> doctorAppointments;
  
  AppointmentScheduler() : doctorAppointments = {};

  bool isTimeSlotAvailable(String doctorId, DateTime time) {
    if (!doctorAppointments.containsKey(doctorId)) return true;
    
    return !doctorAppointments[doctorId]!.any((appointment) =>
        appointment.status == AppointmentStatus.scheduled &&
        appointment.scheduledTime.isAtSameMomentAs(time));
  }

  void scheduleAppointment(Appointment appointment) {
    if (!isTimeSlotAvailable(appointment.doctorId, appointment.scheduledTime)) {
      throw Exception('Time slot is not available');
    }

    doctorAppointments.putIfAbsent(appointment.doctorId, () => []);
    doctorAppointments[appointment.doctorId]!.add(appointment);
  }

  List<Appointment> getDoctorAppointments(String doctorId) {
    return doctorAppointments[doctorId] ?? [];
  }

  List<Appointment> getUpcomingAppointments(String doctorId) {
    var now = DateTime.now();
    return getDoctorAppointments(doctorId)
        .where((appointment) =>
            appointment.status == AppointmentStatus.scheduled &&
            appointment.scheduledTime.isAfter(now))
        .toList();
  }
}