// AI generated
import 'package:test/test.dart';
import '../lib/domain/room.dart';

void main() {
  group('Room Management Tests', () {
    late Room room;
    
    setUp(() {
      room = Room(roomNumber: '101', capacity: 4);
    });

    test('should initialize room with empty beds', () {
      expect(room.beds.length, equals(4));
      expect(room.hasVacancy(), isTrue);
      expect(room.getOccupiedBedCount(), equals(0));
      expect(room.getOccupancyRate(), equals(0.0));
    });

    test('should assign patient to available bed', () {
      expect(room.assignPatient('P1'), isTrue);
      expect(room.getOccupiedBedCount(), equals(1));
      expect(room.getOccupancyRate(), equals(0.25));
    });

    test('should find assigned patient bed', () {
      room.assignPatient('P1');
      var bed = room.beds.firstWhere((b) => b.patientId == 'P1');
      expect(bed.isOccupied, isTrue);
      expect(bed.patientId, equals('P1'));
    });

    test('should release patient bed', () {
      room.assignPatient('P1');
      room.releasePatient('P1');
      expect(room.getOccupiedBedCount(), equals(0));
      expect(room.hasVacancy(), isTrue);
    });

    test('should handle full capacity', () {
      room.assignPatient('P1');
      room.assignPatient('P2');
      room.assignPatient('P3');
      room.assignPatient('P4');
      
      expect(room.hasVacancy(), isFalse);
      expect(room.assignPatient('P5'), isFalse);
      expect(room.getOccupancyRate(), equals(1.0));
    });
  });
}