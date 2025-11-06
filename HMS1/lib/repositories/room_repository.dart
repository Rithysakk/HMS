abstract class IRoomRepository {
  Future<bool> isRoomAvailable(String roomId);
  Future<void> assignPatient(String roomId, String patientId);
  Future<void> removePatient(String roomId, String patientId);
}

class InMemoryRoomRepository implements IRoomRepository {
  final Map<String, List<String>> _roomAssignments = {};

  @override
  Future<bool> isRoomAvailable(String roomId) async {
    return !_roomAssignments.containsKey(roomId) ||
        _roomAssignments[roomId]!.isEmpty;
  }

  @override
  Future<void> assignPatient(String roomId, String patientId) async {
    if (!_roomAssignments.containsKey(roomId)) {
      _roomAssignments[roomId] = [];
    }
    _roomAssignments[roomId]!.add(patientId);
  }

  @override
  Future<void> removePatient(String roomId, String patientId) async {
    if (_roomAssignments.containsKey(roomId)) {
      _roomAssignments[roomId]!.remove(patientId);
    }
  }
}