class ClassModel {
  final String id;
  final String schoolId;
  final String name; // e.g., "Grade 11", "Grade 8"
  final String classTeacherId; // Reference to teachers.id

  ClassModel({
    required this.id,
    required this.schoolId,
    required this.name,
    required this.classTeacherId,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'name': name,
      'classTeacherId': classTeacherId,
    };
  }

  factory ClassModel.fromMap(Map<String, dynamic> map, String docId) {
    return ClassModel(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      name: map['name'] ?? '',
      classTeacherId: map['classTeacherId'] ?? '',
    );
  }
}
