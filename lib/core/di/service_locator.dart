import 'package:get_it/get_it.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../../features/onboarding/data/repositories/app_settings_repository_impl.dart';
import '../../features/onboarding/domain/repositories/app_settings_repository.dart';
import '../../features/onboarding/domain/use_cases/accept_usage_notice.dart';
import '../../features/onboarding/domain/use_cases/load_usage_notice.dart';
import '../../features/onboarding/presentation/controllers/usage_notice_controller.dart';
import '../../features/medication/data/repositories/medication_repository_impl.dart';
import '../../features/medication/data/services/medication_catalog_service.dart';
import '../../features/medication/domain/repositories/medication_repository.dart';
import '../../features/medication/domain/services/medication_catalog_service.dart'
    as domain;
import '../../features/medication/domain/use_cases/load_medications.dart';
import '../../features/medication/domain/use_cases/save_medication.dart';
import '../../features/medication/domain/use_cases/search_medication_catalog.dart';
import '../../features/medication/presentation/controllers/medication_controller.dart';
import '../../features/export/data/services/report_export_service_impl.dart';
import '../../features/export/domain/services/report_export_service.dart';
import '../../features/history/data/repositories/history_repository_impl.dart';
import '../../features/history/domain/repositories/history_repository.dart';
import '../../features/history/presentation/controllers/history_controller.dart';
import '../../features/notifications/data/services/local_notification_service_impl.dart';
import '../../features/notifications/domain/services/local_notification_service.dart';
import '../../features/occurrence/data/repositories/occurrence_repository_impl.dart';
import '../../features/occurrence/domain/repositories/occurrence_repository.dart';
import '../../features/occurrence/presentation/controllers/occurrence_controller.dart';
import '../../features/person_assisted/data/repositories/person_assisted_repository_impl.dart';
import '../../features/person_assisted/domain/repositories/person_assisted_repository.dart';
import '../../features/person_assisted/domain/use_cases/load_person_assisted.dart';
import '../../features/person_assisted/domain/use_cases/save_person_assisted.dart';
import '../../features/person_assisted/presentation/controllers/person_assisted_controller.dart';
import '../../features/settings/data/database/app_database.dart';

final getIt = GetIt.instance;

Future<void> configureDependencies() async {
  if (getIt.isRegistered<AppDatabase>()) {
    return;
  }

  final database = await AppDatabase.open();
  getIt.registerSingleton<AppDatabase>(database);
  getIt.registerLazySingleton<AppSettingsRepository>(
    () => AppSettingsRepositoryImpl(getIt<AppDatabase>()),
  );
  getIt.registerLazySingleton(
    () => LoadUsageNotice(getIt<AppSettingsRepository>()),
  );
  getIt.registerLazySingleton(
    () => AcceptUsageNotice(getIt<AppSettingsRepository>()),
  );
  getIt.registerLazySingleton<MedicationRepository>(
    () => MedicationRepositoryImpl(getIt<AppDatabase>()),
  );
  getIt.registerLazySingleton<domain.MedicationCatalogService>(
    () => const MedicationCatalogServiceImpl(),
  );
  getIt.registerLazySingleton<OccurrenceRepository>(
    () => OccurrenceRepositoryImpl(getIt<AppDatabase>()),
  );
  getIt.registerLazySingleton<HistoryRepository>(
    () => HistoryRepositoryImpl(getIt<AppDatabase>()),
  );
  getIt.registerLazySingleton<ReportExportService>(
    () => const ReportExportServiceImpl(),
  );
  getIt.registerLazySingleton<LocalNotificationService>(
    () => LocalNotificationServiceImpl(
      FlutterLocalNotificationsPlugin(),
    ),
  );
  getIt.registerLazySingleton(
    () => LoadMedications(getIt<MedicationRepository>()),
  );
  getIt.registerLazySingleton(
    () => SaveMedication(getIt<MedicationRepository>()),
  );
  getIt.registerLazySingleton(
    () => SearchMedicationCatalog(
      getIt<domain.MedicationCatalogService>(),
    ),
  );
  getIt.registerLazySingleton<PersonAssistedRepository>(
    () => PersonAssistedRepositoryImpl(getIt<AppDatabase>()),
  );
  getIt.registerLazySingleton(
    () => LoadPersonAssisted(getIt<PersonAssistedRepository>()),
  );
  getIt.registerLazySingleton(
    () => SavePersonAssisted(getIt<PersonAssistedRepository>()),
  );
  getIt.registerFactory(
    () => UsageNoticeController(
      loadUsageNotice: getIt<LoadUsageNotice>(),
      acceptUsageNotice: getIt<AcceptUsageNotice>(),
    ),
  );
  getIt.registerFactory(
    () => PersonAssistedController(
      loadPersonAssisted: getIt<LoadPersonAssisted>(),
      savePersonAssisted: getIt<SavePersonAssisted>(),
    ),
  );
  getIt.registerFactory(
    () => MedicationController(getIt<LoadMedications>()),
  );
  getIt.registerFactory(
    () => OccurrenceController(getIt<OccurrenceRepository>()),
  );
  getIt.registerFactory(
    () => HistoryController(getIt<HistoryRepository>()),
  );
  await getIt<LocalNotificationService>().initialize();
}
