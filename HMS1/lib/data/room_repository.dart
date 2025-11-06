// AI generated
import '../domain/room.dart';

abstract class RoomRepository {
  Future<Room?> findByNumber(String roomNumber);
  Future<List<Room>> findAll();
  Future<List<Room>> findAvailable();
  Future<void> save(Room room);
  Future<void> delete(String roomNumber);
  Future<List<Room>> findByOccupancyRate(double minRate, double maxRate);
  Future<String?> findPatientRoom(String patientId);
}