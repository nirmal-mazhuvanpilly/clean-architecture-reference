/// Sample Allowances — Domain Layer Barrel File
/// Exposes entities, repository contracts, services, and use cases.
library;

/// =====================
/// 🧱 ENTITIES
/// =====================
/// /// Details
export 'entities/sample_allowance_details/sample_allowances_details_attachments_entity.dart';
export 'entities/sample_allowance_details/sample_allowances_details_container_entity.dart';
export 'entities/sample_allowance_details/sample_allowances_details_dependents_entity.dart';
export 'entities/sample_allowance_details/sample_allowances_details_entity.dart';

/// /// Listing
export 'entities/sample_allowance_listing/sample_allowances_entity.dart';
export 'entities/sample_allowance_listing/sample_allowances_listing_entity.dart';
export 'entities/sample_allowance_listing/sample_allowances_listing_params.dart';

/// /// Request
export 'entities/sample_request_entity/academic_year_entity.dart';
export 'entities/sample_request_entity/delete_dependent_entity.dart';
export 'entities/sample_request_entity/dependents_name_entity.dart';
export 'entities/sample_request_entity/get_dependents_entity.dart';
export 'entities/sample_request_entity/sample_delete_attachment_entity.dart';
export 'entities/sample_request_entity/sample_request_create_form_entity.dart';
export 'entities/sample_request_entity/sample_request_update_form_entity.dart';
export 'entities/sample_request_entity/semesters_entity.dart';
export 'entities/sample_request_entity/update_academic_year_entity.dart';

/// =====================
/// 📦 REPOSITORY CONTRACT
/// =====================
export 'repositories/sample_allowances_repository.dart';

/// =====================
/// 🛠 SERVICES
/// =====================
export 'services/attachment_file_service.dart';
export 'services/form_hash_tracker_service.dart';
export 'services/form_validation_service.dart';
export 'services/update_form_service.dart';

/// =====================
/// 🎯 USE CASES
/// =====================
/// /// Details
export 'use_cases/sample_allowances_details/get_sample_allowances_details_data.dart';

/// /// Listing
export 'use_cases/sample_allowances_listing/get_sample_allowances_data.dart';

/// /// Request
export 'use_cases/sample_allowances_request/create_sample_request.dart';
export 'use_cases/sample_allowances_request/delete_attachment_data.dart';
export 'use_cases/sample_allowances_request/delete_dependent.dart';
export 'use_cases/sample_allowances_request/get_academic_year_data.dart';
export 'use_cases/sample_allowances_request/get_dependents_name_data.dart';
export 'use_cases/sample_allowances_request/update_academic_year.dart';
export 'use_cases/sample_allowances_request/update_sample_request.dart';
