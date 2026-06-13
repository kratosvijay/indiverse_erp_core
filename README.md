# Indiverse Core

[![Flutter](https://img.shields.io/badge/Flutter-3.x-blue.svg)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.x-blue.svg)](https://dart.dev)
[![Firebase](https://img.shields.io/badge/Firebase-indiverse--erp-orange.svg)](https://firebase.google.com)
[![License](https://img.shields.io/badge/License-Proprietary-red.svg)](LICENSE)

> **Shared core library for the Indiverse ERP multi-tenant education platform.**

`indiverse_core` is a Flutter package that provides all shared domain models, repositories, and services used by the [Indiverse ERP App](https://github.com/kratosvijay/indiverse_erp_app). It is designed as a reusable library following clean architecture principles.

---

## Architecture

```
indiverse_core/
├── lib/
│   ├── domain/
│   │   ├── models/           ← All entity models
│   │   └── repositories/     ← Repository interfaces
│   ├── data/
│   │   ├── services/         ← Firebase/Firestore services
│   │   └── repositories/     ← Repository implementations
│   └── theme/                ← Shared theme (AppTheme)
└── test/
```

---

## Core Models

### Multi-Tenant Architecture

| Model | Description |
|-------|-------------|
| `Organization` | Top-level entity (educational group, trust) |
| `Branch` | Individual institution within an organization |
| `BranchSettings` | Institution configuration (address, board, timezone) |
| `FeatureFlags` | Module keys for feature flag system |
| `SubscriptionPlan` | SaaS plan definitions (Starter, Growth, Professional, Enterprise) |

### Firestore Structure

```
organizations/{orgId}
    profile
    subscription
    payment_history/{paymentId}
    
    branches/{branchId}
        institutionType: "school" | "college" | "university"
        enabledModules: [...]
        
        students/{studentId}
        staff/{staffId}
        parents/{parentId}
        attendance/{attendanceId}
        fees/{feeId}
        exams/{examId}
        marks/{markId}
        assignments/{assignmentId}
        homework/{homeworkId}
        announcements/{announcementId}
        certificates/{certId}
        transport/{transportId}
        hostel/{hostelId}
        library/{libraryId}
        placements/{placementId}
        leave_requests/{leaveId}
        gate_logs/{gateLogId}

users/{userId}   ← Global user profiles
```

### User Roles

```
Organization Level:   super_admin | organization_owner
Branch Level:         branch_admin | principal | vice_principal | hod | faculty
                      teacher | class_teacher | office_staff | accountant
                      placement_officer | librarian | hostel_warden | driver | gate_keeper
User Level:           student | parent
```

### Student ID Format

```
ORG-BRANCH-YEAR-SEQUENCE
Example: ABC-CBSE-2026-0001
         IND-ENG-2026-0042
```

---

## Services

| Service | Description |
|---------|-------------|
| `FirestoreService` | Multi-tenant Firestore CRUD, streams, pagination, batch ops |
| `FirebaseAuthService` | Auth with real-time termination detection |
| `FcmService` | Firebase Cloud Messaging / push notifications |
| `RemoteConfigService` | Dynamic translations and feature toggles |
| `LocationService` | GPS tracking for transport module |
| `SocialFeedService` | Social posts, reactions, comments |

---

## Feature Flags

Every branch has `enabledModules: [...]`. Use `FeatureFlags` constants:

```dart
// Common modules (all institution types)
FeatureFlags.attendance   // 'attendance'
FeatureFlags.fees         // 'fees'
FeatureFlags.library      // 'library'
FeatureFlags.transport    // 'transport'
FeatureFlags.hostel       // 'hostel'
FeatureFlags.certificates // 'certificates'

// School-only
FeatureFlags.homework     // 'homework'
FeatureFlags.classTeacher // 'class_teacher'
FeatureFlags.pta          // 'pta'

// College-only
FeatureFlags.assignments  // 'assignments'
FeatureFlags.gpa          // 'gpa'
FeatureFlags.placements   // 'placements'
FeatureFlags.internships  // 'internships'

// University-only
FeatureFlags.multiCampus  // 'multi_campus'
FeatureFlags.phdTracking  // 'phd_tracking'
FeatureFlags.accreditation // 'accreditation'
```

---

## SaaS Plans

| Plan | Branches | Students | Price/Month |
|------|----------|----------|-------------|
| Starter | 1 | 500 | ₹1,999 |
| Growth | 2 | 2,000 | ₹4,999 |
| Professional | 5 | 10,000 | ₹9,999 |
| Enterprise | Unlimited | Unlimited | Custom |

---

## Installation

This package is a local path dependency for `indiverse_app`:

```yaml
dependencies:
  indiverse_core:
    path: ../indiverse_core
```

---

## Firebase

This library targets the `indiverse-erp` Firebase project.

Required configuration files (supplied separately):
- `google-services.json` (Android)
- `GoogleService-Info.plist` (iOS)
- `firebase_options.dart`

---

## Testing

```bash
cd indiverse_core
flutter test
```

---

## Repository

- App: [kratosvijay/indiverse_erp_app](https://github.com/kratosvijay/indiverse_erp_app)
- Core: [kratosvijay/indiverse_erp_core](https://github.com/kratosvijay/indiverse_erp_core)

---

## License

Proprietary — Indiverse Technologies Pvt. Ltd. All rights reserved.
