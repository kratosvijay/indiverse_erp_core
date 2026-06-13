# School Core Library (`school_core`)

A shared core Dart/Flutter library that serves as the unified data and business logic foundation for the **School ERP** application ecosystem. This library is used by the Admin App, Parent App, and Driver App.

## Features

This package aggregates all shared models, authentication routines, cloud service abstractions, location utilities, and base theme styles to ensure consistent behavior across client platforms:

### 1. Data Models
Contains type-safe serialization/deserialization methods (`toMap()` / `fromMap()`) for all core ERP data nodes:
- **Users & Entities**: `UserModel`, `Student`, `Parent`, `Teacher`, `School`, `Section`, `Subject`
- **Academics**: `Homework`, `Exam`, `Mark`, `Timetable`, `TeacherAssignment`
- **Logistics & Health**: `Attendance`, `Fee`, `LeaveRequest`, `GateLog`, `Visitor`, `EventModel`
- **Communications**: `ChatRoom`, `Message`, `NotificationModel`
- **Transport**: `Vehicle`, `VehicleLocation`

### 2. Infrastructure Services
Ready-to-use services utilizing GetX for dependency injection:
- **`FirebaseAuthService`**: Wrapper for session management, sign-ups, sign-ins, and role-based redirects.
- **`FirestoreService`**: Simplifies CRUD operations for all entities on Google Cloud Firestore.
- **`FCMService`**: Configurations for Firebase Cloud Messaging notifications.
- **`RemoteConfigService`**: Integrates Firebase Remote Config for features like feature flags or app updates.
- **`LocationService`**: Core wrappers for handling GPS updates and location streaming (used primarily by the Driver tracking components).

---

## Installation & Getting Started

Add the library to your client Flutter application's `pubspec.yaml` by referencing the GitHub repository:

```yaml
dependencies:
  flutter:
    sdk: flutter
  school_core:
    git:
      url: https://github.com/kratosvijay/myschoolapp_core.git
      ref: main
```

Run the following command to retrieve the package:
```bash
flutter pub get
```

---

## Basic Usage

### Initializing Authentication Service
Find and interact with the authentication service anywhere in your codebase using `Get.find()`:

```dart
import 'package:get/get.dart';
import 'package:school_core/school_core.dart';

void performLogin() async {
  final authService = Get.find<FirebaseAuthService>();
  
  UserModel? user = await authService.signInWithEmailAndPassword(
    email: "school.admin@demo.com",
    password: "password123",
  );
  
  if (user != null) {
    print("Logged in as ${user.name} with role: ${user.role.name}");
  }
}
```

### Serializing Models
Create and map structures dynamically:

```dart
import 'package:school_core/school_core.dart';

final newStudent = Student(
  id: "student_123",
  schoolId: "petit_123",
  admissionNumber: "ADM-9988",
  name: "Jane Doe",
  classId: "10",
  sectionId: "A",
  parentId: "parent_456",
  gender: "Female",
  dob: DateTime(2011, 4, 15),
  bloodGroup: "O+",
  medicalInfo: {},
  documents: [],
  timeline: [],
  isActive: true,
);

// Convert to Firestore Map
Map<String, dynamic> firestoreData = newStudent.toMap();
```
