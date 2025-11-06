// AI generated
import '../room_repository.dart';
import '../../domain/room.dart';

class MemoryRoomRepository implements RoomRepository {
  final Map<String, Room> _rooms = {};

  @override
  Future<Room?> findByNumber(String roomNumber) async {
    return _rooms[roomNumber];
  }

  @override
  Future<List<Room>> findAll() async {
    return _rooms.values.toList();
  }

  @override
  Future<List<Room>> findAvailable() async {
    return _rooms.values
        .where((room) => room.hasVacancy())
        .toList();
  }

  @override
  Future<void> save(Room room) async {
    _rooms[room.roomNumber] = room;
  }

  @override
  Future<void> delete(String roomNumber) async {
    _rooms.remove(roomNumber);
  }

  @override
  Future<List<Room>> findByOccupancyRate(double minRate, double maxRate) async {
    return _rooms.values
        .where((room) {
          final rate = room.getOccupancyRate();
          return rate >= minRate && rate <= maxRate;
        })
        .toList();
  }

  @override
  Future<String?> findPatientRoom(String patientId) async {
    for (var room in _rooms.values) {
      for (var bed in room.beds) {
        if (bed.patientId == patientId) {
          return room.roomNumber;
        }
      }
    }
    return null;
  }
}