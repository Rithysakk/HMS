// AI generated
import 'dart:io';
import '../../services/room_service.dart';
import '../../domain/room.dart';

class RoomController {
  final RoomService _service;

  RoomController(this._service);

  Future<void> addNewRoom() async {
    stdout.write('Enter room number: ');
    final roomNumber = stdin.readLineSync() ?? '';
    
    stdout.write('Enter capacity (number of beds): ');
    final capacity = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

    try {
      final room = await _service.addRoom(
        roomNumber: roomNumber,
        capacity: capacity,
      );
      print('\nRoom added successfully!');
      _printRoomDetails(room);
    } catch (e) {
      print('\nError: ${e.toString()}');
    }
  }

  Future<void> viewRoomStatus() async {
    stdout.write('Enter room number: ');
    final roomNumber = stdin.readLineSync() ?? '';

    try {
      final room = await _service.findRoom(roomNumber);
      if (room != null) {
        _printRoomDetails(room);
      } else {
        print('Room not found.');
      }
    } catch (e) {
      print('\nError: ${e.toString()}');
    }
  }

  Future<void> listAllRooms() async {
    try {
      final stats = await _service.getRoomStatistics();
      
      print('\nHospital Room Statistics');
      print('----------------------');
      print('Total Rooms: ${stats["totalRooms"]}');
      print('Total Beds: ${stats["totalBeds"]}');
      print('Occupied Beds: ${stats["occupiedBeds"]}');
      print('Overall Occupancy Rate: ${(stats["occupancyRate"] * 100).toStringAsFixed(1)}%');
      print('Available Rooms: ${stats["availableRooms"]}');
      print('Full Rooms: ${stats["fullRooms"]}');
    } catch (e) {
      print('\nError: ${e.toString()}');
    }
  }

  Future<void> findAvailableRooms() async {
    try {
      final rooms = await _service.findAvailableRooms();
      
      print('\nAvailable Rooms');
      print('---------------');
      if (rooms.isEmpty) {
        print('No rooms available.');
        return;
      }

      for (var room in rooms) {
        _printRoomSummary(room);
      }
    } catch (e) {
      print('\nError: ${e.toString()}');
    }
  }

  void _printRoomDetails(Room room) {
    print('\nRoom Details');
    print('------------');
    print('Room Number: ${room.roomNumber}');
    print('Capacity: ${room.capacity} beds');
    print('Occupied Beds: ${room.getOccupiedBedCount()}');
    print('Occupancy Rate: ${(room.getOccupancyRate() * 100).toStringAsFixed(1)}%');
    print('Status: ${room.hasVacancy() ? "Available" : "Full"}');

    print('\nBed Status:');
    for (var bed in room.beds) {
      print('${bed.id}: ${bed.isOccupied ? "Occupied by Patient ${bed.patientId}" : "Vacant"}');
    }
  }

  void _printRoomSummary(Room room) {
    print('\nRoom ${room.roomNumber}');
    print('Capacity: ${room.capacity}');
    print('Available Beds: ${room.capacity - room.getOccupiedBedCount()}');
    print('Occupancy: ${(room.getOccupancyRate() * 100).toStringAsFixed(1)}%');
  }
}