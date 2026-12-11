import '../../../../core/errors/failure.dart';
import '../../../../core/result/result.dart';
import '../repositories/app_settings_repository.dart';
import 'load_usage_notice.dart';

class AcceptUsageNotice {
  const AcceptUsageNotice(this._repository);

  final AppSettingsRepository _repository;

  Future<Result<void>> call() async {
    try {
      await _repository.write(LoadUsageNotice.key, 'true');
      return const Success(null);
    } on Object {
      return const ErrorResult(
        PersistenceFailure('Não foi possível salvar sua escolha.'),
      );
    }
  }
}
