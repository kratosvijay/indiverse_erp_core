import 'package:cloud_firestore/cloud_firestore.dart';

class VehicleLocation {
  final String id; // Vehicle ID
  final String schoolId;
  final double latitude;
  final double longitude;
  final double bearing;
  final double speed;
  final bool isActive;
  final DateTime lastUpdated;

  VehicleLocation({
    required this.id,
    required this.schoolId,
    required this.latitude,
    required this.longitude,
    required this.bearing,
    required this.speed,
    required this.isActive,
    required this.lastUpdated,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'latitude': latitude,
      'longitude': longitude,
      'bearing': bearing,
      'speed': speed,
      'isActive': isActive,
      'lastUpdated': Timestamp.fromDate(lastUpdated),
    };
  }

  factory VehicleLocation.fromMap(Map<String, dynamic> map, String docId) {
    return VehicleLocation(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      latitude: (map['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (map['longitude'] as num?)?.toDouble() ?? 0.0,
      bearing: (map['bearing'] as num?)?.toDouble() ?? 0.0,
      speed: (map['speed'] as num?)?.toDouble() ?? 0.0,
      isActive: map['isActive'] ?? false,
      lastUpdated: (map['lastUpdated'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}
