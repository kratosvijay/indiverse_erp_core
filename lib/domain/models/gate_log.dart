import 'package:cloud_firestore/cloud_firestore.dart';

enum GateLogType {
  entry,
  exit;

  String get value {
    switch (this) {
      case GateLogType.entry: return 'entry';
      case GateLogType.exit: return 'exit';
    }
  }

  static GateLogType fromValue(String val) {
    return GateLogType.values.firstWhere(
      (e) => e.value == val,
      orElse: () => GateLogType.entry,
    );
  }
}

class GateLog {
  final String id;
  final String schoolId;
  final String studentId;
  final String gateKeeperId; // UID of Gate Keeper
  final GateLogType logType;
  final DateTime timestamp;

  GateLog({
    required this.id,
    required this.schoolId,
    required this.studentId,
    required this.gateKeeperId,
    required this.logType,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'studentId': studentId,
      'gateKeeperId': gateKeeperId,
      'logType': logType.value,
      'timestamp': Timestamp.fromDate(timestamp),
    };
  }

  factory GateLog.fromMap(Map<String, dynamic> map, String docId) {
    return GateLog(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      studentId: map['studentId'] ?? '',
      gateKeeperId: map['gateKeeperId'] ?? '',
      logType: GateLogType.fromValue(map['logType'] ?? ''),
      timestamp: (map['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}
