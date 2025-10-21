import 'package:flutter/foundation.dart';
import '../../domain/entities/bill.dart';
import '../../domain/repositories/bill_repository.dart';
import '../../data/models/bill_response.dart';
import '../../data/repositories/bill_repository.dart';

enum BillLoadingState { idle, loading, success, error }

class BillProvider extends ChangeNotifier {
  final BillRepository _repository;
  final BillRepositoryImpl _repositoryImpl;

  BillProvider(this._repository, this._repositoryImpl);

  BillLoadingState _state = BillLoadingState.idle;
  List<Bill> _bills = [];
  BillResponse? _response;
  String? _errorMessage;

  BillLoadingState get state => _state;
  List<Bill> get bills => _bills;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _state == BillLoadingState.loading;
  bool get hasError => _state == BillLoadingState.error;
  bool get hasData => _state == BillLoadingState.success && _bills.isNotEmpty;

  String get sectionTitle => _response?.templateProperties.body.title ?? 'UPCOMING BILLS';
  String get billsCount => _response?.templateProperties.body.billsCount ?? '0';
  String get viewAllText => _response?.templateProperties.ctas?.primary?.title ?? 'view all';

  int? get animationDurationMs {
    final durationString = _response?.templateProperties.body.cardsAnimationConfig?.duration;
    if (durationString != null) {
      try {
        final seconds = double.parse(durationString);
        return (seconds * 1000).toInt();
      } catch (_) {
        return null;
      }
    }
    return null;
  }

  int? get maxCardCount => _response?.templateProperties.body.cardsAnimationConfig?.count;

  Future<void> fetchBills({required bool lessThanTwo, bool forceRefresh = false}) async {
    if (!forceRefresh) {
      _setState(BillLoadingState.loading);
    }

    try {
      _response = await _repositoryImpl.fetchBillResponse(
        lessThanTwo: lessThanTwo,
        forceRefresh: forceRefresh,
      );
      _bills = await _repository.fetchBills(
        lessThanTwo: lessThanTwo,
        forceRefresh: forceRefresh,
      );
      _setState(BillLoadingState.success);
    } catch (e) {
      _errorMessage = e.toString();
      _setState(BillLoadingState.error);
    }
  }

  Future<void> refresh({required bool lessThanTwo}) async {
    await fetchBills(lessThanTwo: lessThanTwo, forceRefresh: true);
  }

  void _setState(BillLoadingState state) {
    _state = state;
    notifyListeners();
  }

  void retry({required bool lessThanTwo}) {
    _errorMessage = null;
    fetchBills(lessThanTwo: lessThanTwo, forceRefresh: true);
  }
}
