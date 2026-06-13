class SubjectScore {
  final double marksObtained;
  final double maxMarks;
  final String grade;

  SubjectScore({
    required this.marksObtained,
    required this.maxMarks,
    required this.grade,
  });

  Map<String, dynamic> toMap() {
    return {
      'marksObtained': marksObtained,
      'maxMarks': maxMarks,
      'grade': grade,
    };
  }

  factory SubjectScore.fromMap(Map<String, dynamic> map) {
    return SubjectScore(
      marksObtained: (map['marksObtained'] as num?)?.toDouble() ?? 0.0,
      maxMarks: (map['maxMarks'] as num?)?.toDouble() ?? 100.0,
      grade: map['grade'] ?? 'F',
    );
  }
}

class Mark {
  final String id;
  final String schoolId;
  final String examId;
  final String studentId;
  final String classId;
  final String sectionId;
  final Map<String, SubjectScore> scores; // subjectId -> SubjectScore
  final double totalMarks;
  final double percentage;
  final int rank;
  final String remarks;

  Mark({
    required this.id,
    required this.schoolId,
    required this.examId,
    required this.studentId,
    required this.classId,
    required this.sectionId,
    required this.scores,
    required this.totalMarks,
    required this.percentage,
    required this.rank,
    required this.remarks,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'examId': examId,
      'studentId': studentId,
      'classId': classId,
      'sectionId': sectionId,
      'scores': scores.map((key, value) => MapEntry(key, value.toMap())),
      'totalMarks': totalMarks,
      'percentage': percentage,
      'rank': rank,
      'remarks': remarks,
    };
  }

  factory Mark.fromMap(Map<String, dynamic> map, String docId) {
    final rawScores = map['scores'] as Map<String, dynamic>? ?? {};
    final parsedScores = rawScores.map(
      (key, value) => MapEntry(key, SubjectScore.fromMap(Map<String, dynamic>.from(value))),
    );

    return Mark(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      examId: map['examId'] ?? '',
      studentId: map['studentId'] ?? '',
      classId: map['classId'] ?? '',
      sectionId: map['sectionId'] ?? '',
      scores: parsedScores,
      totalMarks: (map['totalMarks'] as num?)?.toDouble() ?? 0.0,
      percentage: (map['percentage'] as num?)?.toDouble() ?? 0.0,
      rank: map['rank'] ?? 0,
      remarks: map['remarks'] ?? '',
    );
  }
}
