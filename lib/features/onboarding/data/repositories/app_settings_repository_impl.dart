import '../../../settings/data/database/app_database.dart';
import '../../domain/repositories/app_settings_repository.dart';

class AppSettingsRepositoryImpl implements AppSettingsRepository {
  const AppSettingsRepositoryImpl(this._database);

  final AppDatabase _database;

  @override
  Future<String?> read(String key) {
    return _database.readSetting(key);
  }

  @override
  Future<void> write(String key, String value) {
    return _database.writeSetting(key, value);
  }
}
