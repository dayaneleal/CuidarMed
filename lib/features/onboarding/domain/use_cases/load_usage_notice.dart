import '../../../../core/errors/failure.dart';
import '../../../../core/result/result.dart';
import '../repositories/app_settings_repository.dart';

class LoadUsageNotice {
  const LoadUsageNotice(this._repository);

  static const key = 'usage_notice_accepted';

  final AppSettingsRepository _repository;

  Future<Result<bool>> call() async {
    try {
      final value = await _repository.read(key);
      return Success(value == 'true');
    } on Object {
      return const ErrorResult(
        PersistenceFailure('Não foi possível acessar as configurações locais.'),
      );
    }
  }
}
