library indiverse_core;

// ═══════════════════════════════════════════════════════════════════
// CORE MULTI-TENANT MODELS
// ═══════════════════════════════════════════════════════════════════
export 'domain/models/organization.dart';
export 'domain/models/branch.dart';
export 'domain/models/feature_flags.dart';
export 'domain/models/subscription_plan.dart';
export 'domain/models/subscription_model.dart';

// ═══════════════════════════════════════════════════════════════════
// USER & AUTHENTICATION MODELS
// ═══════════════════════════════════════════════════════════════════
export 'domain/models/user.dart';
export 'domain/models/student.dart';
export 'domain/models/parent.dart';
export 'domain/models/teacher.dart';
export 'domain/role_permissions.dart';

// ═══════════════════════════════════════════════════════════════════
// ACADEMIC MODELS
// ═══════════════════════════════════════════════════════════════════
export 'domain/models/school.dart';       // Legacy — still used by some views
export 'domain/models/class_model.dart';  // Legacy — maps to department
export 'domain/models/section.dart';      // Legacy — maps to batch
export 'domain/models/subject.dart';
export 'domain/models/teacher_assignment.dart';
export 'domain/models/attendance.dart';
export 'domain/models/homework.dart';
export 'domain/models/timetable.dart';
export 'domain/models/timetable_models.dart';
export 'domain/models/exam.dart';
export 'domain/models/mark.dart';
export 'domain/models/event_model.dart';

// ═══════════════════════════════════════════════════════════════════
// FINANCIAL MODELS
// ═══════════════════════════════════════════════════════════════════
export 'domain/models/fee.dart';
export 'domain/models/invoice_model.dart';
export 'domain/models/pricing_config.dart';

// ═══════════════════════════════════════════════════════════════════
// TRANSPORT MODELS
// ═══════════════════════════════════════════════════════════════════
export 'domain/models/vehicle.dart';
export 'domain/models/vehicle_location.dart';
export 'domain/models/transport_models.dart';

// ═══════════════════════════════════════════════════════════════════
// COMMUNICATION MODELS
// ═══════════════════════════════════════════════════════════════════
export 'domain/models/notification_model.dart';
export 'domain/models/announcement.dart';
export 'domain/models/chat_room.dart';
export 'domain/models/message.dart';
export 'domain/models/social_post.dart';
export 'domain/models/social_comment.dart';
export 'domain/models/social_reaction.dart';

// ═══════════════════════════════════════════════════════════════════
// SECURITY / GATE MODELS
// ═══════════════════════════════════════════════════════════════════
export 'domain/models/leave_request.dart';
export 'domain/models/gate_log.dart';
export 'domain/models/visitor.dart';
export 'domain/models/student_exit_request.dart';
export 'domain/models/gate_pass.dart';
export 'domain/models/pickup_person.dart';
export 'domain/models/student_exit_log.dart';
export 'domain/models/student_reentry_log.dart';
export 'domain/models/gate_verification.dart';
export 'domain/models/visitor_entry.dart';

// ═══════════════════════════════════════════════════════════════════
// CLASS TEACHER MODELS (School-specific)
// ═══════════════════════════════════════════════════════════════════
export 'domain/models/homework_assignment.dart';
export 'domain/models/homework_completion.dart';
export 'domain/models/class_teacher_assignment.dart';
export 'domain/models/class_teacher_report.dart';
export 'domain/models/class_teacher_note.dart';
export 'domain/models/class_teacher_announcement.dart';

// ═══════════════════════════════════════════════════════════════════
// CERTIFICATES
// ═══════════════════════════════════════════════════════════════════
export 'domain/models/certificate_request.dart';
export 'domain/models/certificate_template.dart';

// ═══════════════════════════════════════════════════════════════════
// REPOSITORIES
// ═══════════════════════════════════════════════════════════════════
export 'domain/repositories/class_teacher_repository.dart';
export 'data/repositories/class_teacher_repository_impl.dart';
export 'domain/repositories/teacher_subject_assignment_repository.dart';
export 'data/repositories/teacher_subject_assignment_repository_impl.dart';
export 'domain/repositories/timetable_repository.dart';
export 'data/repositories/timetable_repository_impl.dart';
export 'domain/repositories/exit_security_repository.dart';
export 'data/repositories/exit_security_repository_impl.dart';
export 'domain/repositories/homework_repository.dart';
export 'data/repositories/homework_repository_impl.dart';
export 'domain/repositories/subscription_repository.dart';
export 'data/repositories/subscription_repository_impl.dart';

// ═══════════════════════════════════════════════════════════════════
// SERVICES
// ═══════════════════════════════════════════════════════════════════
export 'data/services/firestore_service.dart';
export 'data/services/firebase_auth_service.dart';
export 'data/services/fcm_service.dart';
export 'data/services/location_service.dart';
export 'data/services/remote_config_service.dart';
export 'data/services/social_feed_service.dart';

// ═══════════════════════════════════════════════════════════════════
// THEME
// ═══════════════════════════════════════════════════════════════════
export 'theme/app_theme.dart';
