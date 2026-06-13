import 'package:cloud_firestore/cloud_firestore.dart';

class DriverModel {
  final String id; // DRV-XXXX
  final String schoolId;
  final String uid; // Firebase Auth UID
  final String name;
  final String phone;
  final String address;
  final String licenseNumber;
  final DateTime licenseExpiry;
  final String aadhaarNumber;
  final String emergencyContact;
  final String photoUrl;
  final bool isActive;

  DriverModel({
    required this.id,
    required this.schoolId,
    required this.uid,
    required this.name,
    required this.phone,
    required this.address,
    required this.licenseNumber,
    required this.licenseExpiry,
    required this.aadhaarNumber,
    required this.emergencyContact,
    required this.photoUrl,
    required this.isActive,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'uid': uid,
      'name': name,
      'phone': phone,
      'address': address,
      'licenseNumber': licenseNumber,
      'licenseExpiry': Timestamp.fromDate(licenseExpiry),
      'aadhaarNumber': aadhaarNumber,
      'emergencyContact': emergencyContact,
      'photoUrl': photoUrl,
      'isActive': isActive,
    };
  }

  factory DriverModel.fromMap(Map<String, dynamic> map, String docId) {
    return DriverModel(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      uid: map['uid'] ?? '',
      name: map['name'] ?? '',
      phone: map['phone'] ?? '',
      address: map['address'] ?? '',
      licenseNumber: map['licenseNumber'] ?? '',
      licenseExpiry: (map['licenseExpiry'] as Timestamp?)?.toDate() ?? DateTime.now(),
      aadhaarNumber: map['aadhaarNumber'] ?? '',
      emergencyContact: map['emergencyContact'] ?? '',
      photoUrl: map['photoUrl'] ?? '',
      isActive: map['isActive'] ?? true,
    );
  }
}

class RouteStop {
  final String stopName;
  final double latitude;
  final double longitude;
  final int sequence;

  RouteStop({
    required this.stopName,
    required this.latitude,
    required this.longitude,
    required this.sequence,
  });

  Map<String, dynamic> toMap() {
    return {
      'stopName': stopName,
      'latitude': latitude,
      'longitude': longitude,
      'sequence': sequence,
    };
  }

  factory RouteStop.fromMap(Map<String, dynamic> map) {
    return RouteStop(
      stopName: map['stopName'] ?? '',
      latitude: (map['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (map['longitude'] as num?)?.toDouble() ?? 0.0,
      sequence: map['sequence'] ?? 0,
    );
  }
}

class RouteModel {
  final String id;
  final String schoolId;
  final String routeName;
  final String routeCode;
  final String startPoint;
  final String endPoint;
  final List<RouteStop> stops;

  RouteModel({
    required this.id,
    required this.schoolId,
    required this.routeName,
    required this.routeCode,
    required this.startPoint,
    required this.endPoint,
    required this.stops,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'routeName': routeName,
      'routeCode': routeCode,
      'startPoint': startPoint,
      'endPoint': endPoint,
      'stops': stops.map((s) => s.toMap()).toList(),
    };
  }

  factory RouteModel.fromMap(Map<String, dynamic> map, String docId) {
    final rawStops = map['stops'] as List<dynamic>? ?? [];
    final stopsList = rawStops.map((s) => RouteStop.fromMap(Map<String, dynamic>.from(s))).toList();
    stopsList.sort((a, b) => a.sequence.compareTo(b.sequence));

    return RouteModel(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      routeName: map['routeName'] ?? '',
      routeCode: map['routeCode'] ?? '',
      startPoint: map['startPoint'] ?? '',
      endPoint: map['endPoint'] ?? '',
      stops: stopsList,
    );
  }
}

class StudentTransportAssignment {
  final String id; // Student ID
  final String schoolId;
  final String studentName;
  final String vehicleId;
  final String routeId;
  final String stopName;
  final double latitude;
  final double longitude;

  StudentTransportAssignment({
    required this.id,
    required this.schoolId,
    required this.studentName,
    required this.vehicleId,
    required this.routeId,
    required this.stopName,
    required this.latitude,
    required this.longitude,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'studentName': studentName,
      'vehicleId': vehicleId,
      'routeId': routeId,
      'stopName': stopName,
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  factory StudentTransportAssignment.fromMap(Map<String, dynamic> map, String docId) {
    return StudentTransportAssignment(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      studentName: map['studentName'] ?? '',
      vehicleId: map['vehicleId'] ?? '',
      routeId: map['routeId'] ?? '',
      stopName: map['stopName'] ?? '',
      latitude: (map['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (map['longitude'] as num?)?.toDouble() ?? 0.0,
    );
  }
}

class TransportTrip {
  final String id;
  final String schoolId;
  final String vehicleId;
  final String routeId;
  final String driverId;
  final String tripType; // 'pickup' | 'drop' | 'special'
  final String status; // 'pending_verification' | 'ready_to_start' | 'active' | 'paused' | 'completed'
  final DateTime? verificationTimestamp;
  final String? verifiedByTeacherId;
  final bool startRequestSent;
  final DateTime? startedAt;
  final DateTime? completedAt;
  final Map<String, String> studentStatuses; // studentId -> 'boarded' | 'absent' | 'leave'
  final int currentStopIndex;

  TransportTrip({
    required this.id,
    required this.schoolId,
    required this.vehicleId,
    required this.routeId,
    required this.driverId,
    required this.tripType,
    required this.status,
    this.verificationTimestamp,
    this.verifiedByTeacherId,
    this.startRequestSent = false,
    this.startedAt,
    this.completedAt,
    required this.studentStatuses,
    this.currentStopIndex = 0,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'vehicleId': vehicleId,
      'routeId': routeId,
      'driverId': driverId,
      'tripType': tripType,
      'status': status,
      'verificationTimestamp': verificationTimestamp != null ? Timestamp.fromDate(verificationTimestamp!) : null,
      'verifiedByTeacherId': verifiedByTeacherId,
      'startRequestSent': startRequestSent,
      'startedAt': startedAt != null ? Timestamp.fromDate(startedAt!) : null,
      'completedAt': completedAt != null ? Timestamp.fromDate(completedAt!) : null,
      'studentStatuses': studentStatuses,
      'currentStopIndex': currentStopIndex,
    };
  }

  factory TransportTrip.fromMap(Map<String, dynamic> map, String docId) {
    final rawStatuses = map['studentStatuses'] as Map<dynamic, dynamic>? ?? {};
    final statusesMap = rawStatuses.map((k, v) => MapEntry(k.toString(), v.toString()));

    return TransportTrip(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      vehicleId: map['vehicleId'] ?? '',
      routeId: map['routeId'] ?? '',
      driverId: map['driverId'] ?? '',
      tripType: map['tripType'] ?? 'pickup',
      status: map['status'] ?? 'pending_verification',
      verificationTimestamp: (map['verificationTimestamp'] as Timestamp?)?.toDate(),
      verifiedByTeacherId: map['verifiedByTeacherId'],
      startRequestSent: map['startRequestSent'] ?? false,
      startedAt: (map['startedAt'] as Timestamp?)?.toDate(),
      completedAt: (map['completedAt'] as Timestamp?)?.toDate(),
      studentStatuses: statusesMap,
      currentStopIndex: map['currentStopIndex'] ?? 0,
    );
  }
}

class TripLocationModel {
  final String id;
  final String tripId;
  final double latitude;
  final double longitude;
  final double speed;
  final double heading;
  final DateTime timestamp;

  TripLocationModel({
    required this.id,
    required this.tripId,
    required this.latitude,
    required this.longitude,
    required this.speed,
    required this.heading,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'tripId': tripId,
      'latitude': latitude,
      'longitude': longitude,
      'speed': speed,
      'heading': heading,
      'timestamp': Timestamp.fromDate(timestamp),
    };
  }

  factory TripLocationModel.fromMap(Map<String, dynamic> map, String docId) {
    return TripLocationModel(
      id: docId,
      tripId: map['tripId'] ?? '',
      latitude: (map['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (map['longitude'] as num?)?.toDouble() ?? 0.0,
      speed: (map['speed'] as num?)?.toDouble() ?? 0.0,
      heading: (map['heading'] as num?)?.toDouble() ?? 0.0,
      timestamp: (map['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}
