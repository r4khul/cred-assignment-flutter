import '../entities/bill.dart';

abstract class BillRepository {
  Future<List<Bill>> fetchBills({required bool lessThanTwo, bool forceRefresh = false});
}

