import '../../../../core/network/api_client.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/cache/cache_service.dart';
import '../models/bill_response.dart';
import '../models/bill_model.dart';
import '../../domain/entities/bill.dart';
import '../../domain/repositories/bill_repository.dart' as domain;
import 'package:flutter/foundation.dart';

class BillRepositoryImpl implements domain.BillRepository {
  final ApiClient _apiClient;
  final CacheService _cacheService;

  BillRepositoryImpl(this._apiClient, this._cacheService);

  String _getCacheKey(bool lessThanTwo) => lessThanTwo ? 'bills_less_than_two' : 'bills_more_than_two';

  @override
  Future<List<Bill>> fetchBills({required bool lessThanTwo, bool forceRefresh = false}) async {
    final cacheKey = _getCacheKey(lessThanTwo);

    if (!forceRefresh) {
      final cachedData = await _cacheService.getBillsData(cacheKey);
      if (cachedData != null) {
        try {
          if (kDebugMode) {
            print('Returning cached data for: $cacheKey');
          }
          final billResponse = BillResponse.fromJson(cachedData);
          return billResponse.templateProperties.childList
              .map((card) => BillModel.fromCardBody(card.templateProperties.body).toEntity())
              .toList();
        } catch (e) {
          if (kDebugMode) {
            print('Cache parse error: $e');
          }
          await _cacheService.clearBillsCache(cacheKey);
        }
      }
    }

    try {
      final endpoint = lessThanTwo
          ? ApiConstants.lessThanTwoEndpoint
          : ApiConstants.moreThanTwoEndpoint;

      final response = await _apiClient.get(endpoint);

      if (response.statusCode == 200) {
        final data = response.data as Map<String, dynamic>;
        await _cacheService.saveBillsData(cacheKey, data);
        
        if (kDebugMode) {
          print('Cached fresh data for: $cacheKey');
        }

        final billResponse = BillResponse.fromJson(data);
        return billResponse.templateProperties.childList
            .map((card) => BillModel.fromCardBody(card.templateProperties.body).toEntity())
            .toList();
      }

      throw Exception('Failed to load bills');
    } catch (e) {
      final cachedData = await _cacheService.getBillsData(cacheKey);
      if (cachedData != null) {
        try {
          if (kDebugMode) {
            print('API failed, returning stale cache for: $cacheKey');
          }
          final billResponse = BillResponse.fromJson(cachedData);
          return billResponse.templateProperties.childList
              .map((card) => BillModel.fromCardBody(card.templateProperties.body).toEntity())
              .toList();
        } catch (_) {}
      }
      throw Exception('Error fetching bills: $e');
    }
  }

  Future<BillResponse> fetchBillResponse({required bool lessThanTwo, bool forceRefresh = false}) async {
    final cacheKey = _getCacheKey(lessThanTwo);

    if (!forceRefresh) {
      final cachedData = await _cacheService.getBillsData(cacheKey);
      if (cachedData != null) {
        try {
          return BillResponse.fromJson(cachedData);
        } catch (e) {
          await _cacheService.clearBillsCache(cacheKey);
        }
      }
    }

    try {
      final endpoint = lessThanTwo
          ? ApiConstants.lessThanTwoEndpoint
          : ApiConstants.moreThanTwoEndpoint;

      final response = await _apiClient.get(endpoint);

      if (response.statusCode == 200) {
        final data = response.data as Map<String, dynamic>;
        await _cacheService.saveBillsData(cacheKey, data);
        return BillResponse.fromJson(data);
      }

      throw Exception('Failed to load bill response');
    } catch (e) {
      final cachedData = await _cacheService.getBillsData(cacheKey);
      if (cachedData != null) {
        try {
          return BillResponse.fromJson(cachedData);
        } catch (_) {}
      }
      throw Exception('Error fetching bill response: $e');
    }
  }
}
