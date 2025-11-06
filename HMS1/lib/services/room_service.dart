// AI generated
import '../domain/room.dart';
import '../data/room_repository.dart';
import 'package:uuid/uuid.dart';

class RoomService {
  final RoomRepository _repository;

  RoomService(this._repository);

  Future<Room> addRoom({
    required String roomNumber,
    required int capacity,
  }) async {
    if (await _repository.findByNumber(roomNumber) != null) {
      throw Exception('Room number already exists');
    }

    final room = Room(
      roomNumber: roomNumber,
      capacity: capacity,
    );
    
    await _repository.save(room);
    return room;
  }

  Future<List<Room>> findAvailableRooms() async {
    return _repository.findAvailable();
  }

  Future<Room?> findPatientRoom(String patientId) async {
    final roomNumber = await _repository.findPatientRoom(patientId);
    if (roomNumber == null) return null;
    return _repository.findByNumber(roomNumber);
  }

  Future<Room?> findRoom(String roomNumber) async {
    return _repository.findByNumber(roomNumber);
  }

  Future<List<Room>> getRoomsByOccupancy({
    double minRate = 0.0,
    double maxRate = 1.0,
  }) async {
    return _repository.findByOccupancyRate(minRate, maxRate);
  }

  Future<Map<String, dynamic>> getRoomStatistics() async {
    final rooms = await _repository.findAll();
    
    int totalRooms = rooms.length;
    int totalBeds = 0;
    int occupiedBeds = 0;
    
    for (var room in rooms) {
      totalBeds += room.capacity;
      occupiedBeds += room.getOccupiedBedCount();
    }

    return {
      'totalRooms': totalRooms,
      'totalBeds': totalBeds,
      'occupiedBeds': occupiedBeds,
      'occupancyRate': totalBeds > 0 ? occupiedBeds / totalBeds : 0.0,
      'availableRooms': rooms.where((r) => r.hasVacancy()).length,
      'fullRooms': rooms.where((r) => !r.hasVacancy()).length,
    };
  }
}