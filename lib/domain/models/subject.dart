class Subject {
  final String id;
  final String schoolId;
  final String name; // e.g., "Mathematics", "Science"
  final String code; // e.g., "MATH101", "SCI202"

  Subject({
    required this.id,
    required this.schoolId,
    required this.name,
    required this.code,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'name': name,
      'code': code,
    };
  }

  factory Subject.fromMap(Map<String, dynamic> map, String docId) {
    return Subject(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      name: map['name'] ?? '',
      code: map['code'] ?? '',
    );
  }
}
