class Section {
  final String id;
  final String schoolId;
  final String classId; // Reference to classes.id
  final String name; // e.g., "A", "B", "C"
  final String classTeacherId; // Reference to teachers.id

  Section({
    required this.id,
    required this.schoolId,
    required this.classId,
    required this.name,
    required this.classTeacherId,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'classId': classId,
      'name': name,
      'classTeacherId': classTeacherId,
    };
  }

  factory Section.fromMap(Map<String, dynamic> map, String docId) {
    return Section(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      classId: map['classId'] ?? '',
      name: map['name'] ?? '',
      classTeacherId: map['classTeacherId'] ?? '',
    );
  }
}
