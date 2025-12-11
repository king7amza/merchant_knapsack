// lib/native/services/knapsack_service.dart
import 'package:merchant_knapsack/native/knapsack_ffi.dart';
import 'package:merchant_knapsack/native/models/supplier_ffi_model.dart';

class KnapsackService {
  /// يحسب أفضل توزيع للميزانية على الموردين
  List<SupplierFfiModel> getSuppliers({
    required int budget,
    required List<int> quantities,
    required List<int> prices,
    required List<String> names,
  }) {
    return getSuppliersFFi(
      budget: budget,
      quantities: quantities,
      prices: prices,
      names: names,
    ); // ← اسم دالة FFI منقّح
  }

  /// يحسب إجمالي الكمية المشتراة
  double calculateTotalQuantity({
    required int budget,
    required List<int> quantities,
    required List<int> prices,
  }) {
    return calculateTotalQuantityFFi(budget, quantities, prices);
  }

  /// يحسب إجمالي السعر المدفوع
  double calculateTotalPrice({
    required int budget,
    required List<int> quantities,
    required List<int> prices,
  }) {
    return calculateTotalPriceFFi(budget, quantities, prices);
  }

  /// يرجع نسب الكفاءة (quantity/price) مرتبة
  // List<double> getLeaderboard({
  //   required List<int> quantities,
  //   required List<int> prices,
  // }) {
  //   return leaderboardFFi(quantities, prices);
  // }
}
