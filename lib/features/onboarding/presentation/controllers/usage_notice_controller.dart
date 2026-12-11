import 'package:flutter/foundation.dart';

import '../../../../core/result/result.dart';
import '../../domain/use_cases/accept_usage_notice.dart';
import '../../domain/use_cases/load_usage_notice.dart';

class UsageNoticeController extends ChangeNotifier {
  UsageNoticeController({
    required LoadUsageNotice loadUsageNotice,
    required AcceptUsageNotice acceptUsageNotice,
  })  : _loadUsageNotice = loadUsageNotice,
        _acceptUsageNotice = acceptUsageNotice;

  final LoadUsageNotice _loadUsageNotice;
  final AcceptUsageNotice _acceptUsageNotice;

  bool _isLoading = true;
  bool _hasAccepted = false;
  String? _errorMessage;

  bool get isLoading => _isLoading;
  bool get hasAccepted => _hasAccepted;
  String? get errorMessage => _errorMessage;

  void reset() {
    _isLoading = false;
    _hasAccepted = false;
    _errorMessage = null;
    notifyListeners();
  }

  Future<void> load() async {
    final result = await _loadUsageNotice();
    if (result is Success<bool>) {
      _hasAccepted = result.value;
      _errorMessage = null;
    } else if (result is ErrorResult<bool>) {
      _errorMessage = result.failure.message;
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<bool> accept() async {
    final result = await _acceptUsageNotice();
    if (result is Success<void>) {
      _hasAccepted = true;
      _errorMessage = null;
      notifyListeners();
      return true;
    }

    if (result is ErrorResult<void>) {
      _errorMessage = result.failure.message;
      notifyListeners();
    }
    return false;
  }
}
