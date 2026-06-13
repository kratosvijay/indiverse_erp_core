import 'package:cloud_firestore/cloud_firestore.dart';

class Vehicle {
  final String id;
  final String schoolId;
  final String vehicleNumber;
  final String vehicleName;
  final String vehicleType;
  final int seatingCapacity;
  final bool gpsEnabled;
  final DateTime insuranceExpiry;
  final DateTime permitExpiry;
  final String driverId; // Reference to drivers.id
  final String routeId;  // Reference to routes.id

  Vehicle({
    required this.id,
    required this.schoolId,
    required this.vehicleNumber,
    required this.vehicleName,
    required this.vehicleType,
    required this.seatingCapacity,
    required this.gpsEnabled,
    required this.insuranceExpiry,
    required this.permitExpiry,
    required this.driverId,
    required this.routeId,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'vehicleNumber': vehicleNumber,
      'vehicleName': vehicleName,
      'vehicleType': vehicleType,
      'seatingCapacity': seatingCapacity,
      'gpsEnabled': gpsEnabled,
      'insuranceExpiry': Timestamp.fromDate(insuranceExpiry),
      'permitExpiry': Timestamp.fromDate(permitExpiry),
      'driverId': driverId,
      'routeId': routeId,
    };
  }

  factory Vehicle.fromMap(Map<String, dynamic> map, String docId) {
    return Vehicle(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      vehicleNumber: map['vehicleNumber'] ?? '',
      vehicleName: map['vehicleName'] ?? '',
      vehicleType: map['vehicleType'] ?? '',
      seatingCapacity: map['seatingCapacity'] ?? 0,
      gpsEnabled: map['gpsEnabled'] ?? false,
      insuranceExpiry: (map['insuranceExpiry'] as Timestamp?)?.toDate() ?? DateTime.now(),
      permitExpiry: (map['permitExpiry'] as Timestamp?)?.toDate() ?? DateTime.now(),
      driverId: map['driverId'] ?? '',
      routeId: map['routeId'] ?? '',
    );
  }
}
