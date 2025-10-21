import '../../../../core/network/api_client.dart';
import '../../../../core/constants/api_constants.dart';
import '../models/bill_response.dart';
import '../models/bill_model.dart';
import '../../domain/entities/bill.dart';
import '../../domain/repositories/bill_repository.dart' as domain;

class BillRepositoryImpl implements domain.BillRepository {
  final ApiClient _apiClient;

  BillRepositoryImpl(this._apiClient);

  @override
  Future<List<Bill>> fetchBills({required bool lessThanTwo}) async {
    try {
      final endpoint = lessThanTwo
          ? ApiConstants.lessThanTwoEndpoint
          : ApiConstants.moreThanTwoEndpoint;

      final response = await _apiClient.get(endpoint);

      if (response.statusCode == 200) {
        final billResponse = BillResponse.fromJson(response.data);

        return billResponse.templateProperties.childList
            .map((card) => BillModel.fromCardBody(card.templateProperties.body).toEntity())
            .toList();
      }

      throw Exception('Failed to load bills');
    } catch (e) {
      throw Exception('Error fetching bills: $e');
    }
  }

  Future<BillResponse> fetchBillResponse({required bool lessThanTwo}) async {
    try {
      final endpoint = lessThanTwo
          ? ApiConstants.lessThanTwoEndpoint
          : ApiConstants.moreThanTwoEndpoint;

      final response = await _apiClient.get(endpoint);

      if (response.statusCode == 200) {
        return BillResponse.fromJson(response.data);
      }

      throw Exception('Failed to load bill response');
    } catch (e) {
      throw Exception('Error fetching bill response: $e');
    }
  }
}
