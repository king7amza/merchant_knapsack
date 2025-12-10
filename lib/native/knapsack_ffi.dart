import 'dart:ffi';
import 'dart:io';
import 'package:ffi/ffi.dart';
import 'package:merchant_knapsack/native/models/supplier_dto.dart';

/// تعريف الـ struct (قراءة فقط من native memory)
base class Supplier extends Struct {
  @Int32()
  external int quantity;

  @Int32()
  external int quantityPrice;

  @Int32()
  external int purchasedQuantity;

  @Int32()
  external int purchasedQuantityPrice;
}

/// تحميل المكتبة
final DynamicLibrary nativeLib = Platform.isAndroid
    ? DynamicLibrary.open("libknapsack.so")
    : DynamicLibrary.process();

/// =====================
/// getSuppliers
/// =====================
typedef GetSuppliersNative =
    Pointer<Supplier> Function(
      Int32 budget,
      Int32 supplierCount,
      Pointer<Int32> quantity,
      Pointer<Int32> quantityPrice,
    );
typedef GetSuppliersDart =
    Pointer<Supplier> Function(
      int budget,
      int supplierCount,
      Pointer<Int32> quantity,
      Pointer<Int32> quantityPrice,
    );
final GetSuppliersDart _getSuppliers = nativeLib
    .lookup<NativeFunction<GetSuppliersNative>>('getSuppliers')
    .asFunction();

typedef FreeSuppliersNative = Void Function(Pointer<Supplier>);
typedef FreeSuppliersDart = void Function(Pointer<Supplier>);
final FreeSuppliersDart _freeSuppliers = nativeLib
    .lookup<NativeFunction<FreeSuppliersNative>>('freeSuppliers')
    .asFunction();

typedef CalculateTotalPriceNative =
    Double Function(
      Int32 budget,
      Pointer<Int32> quantity,
      Pointer<Int32> quantityPrice,
      Int32 supplierCount,
    );

typedef CalculateTotalPriceDart =
    double Function(
      int budget,
      Pointer<Int32> quantity,
      Pointer<Int32> quantityPrice,
      int supplierCount,
    );
final CalculateTotalPriceDart _calculateTotalPrice = nativeLib
    .lookup<NativeFunction<CalculateTotalPriceNative>>('calculateTotalPrice')
    .asFunction();

double calculateTotalPrice(
  int budget,
  List<int> quantity,
  List<int> quantityPrice,
) {
  final int count = quantity.length;
  final Pointer<Int32> qPtr = calloc<Int32>(count);
  final Pointer<Int32> pPtr = calloc<Int32>(count);

  for (int i = 0; i < count; i++) {
    qPtr[i] = quantity[i];
    pPtr[i] = quantityPrice[i];
  }

  final total = _calculateTotalPrice(budget, qPtr, pPtr, count);

  calloc.free(qPtr);
  calloc.free(pPtr);

  return total;
}

/// دالة Dart المرتّبة اللي ترجع DTOs
List<SupplierDto> getSuppliers(
  int budget,
  List<int> quantity,
  List<int> quantityPrice,
) {
  final int count = quantity.length;
  final Pointer<Int32> quantityPtr = calloc<Int32>(count);
  final Pointer<Int32> quantityPricePtr = calloc<Int32>(count);

  for (int i = 0; i < count; i++) {
    quantityPtr[i] = quantity[i];
    quantityPricePtr[i] = quantityPrice[i];
  }

  final Pointer<Supplier> suppliersPtr = _getSuppliers(
    budget,
    count,
    quantityPtr,
    quantityPricePtr,
  );

  final List<SupplierDto> suppliers = List.generate(count, (i) {
    final ref = suppliersPtr.elementAt(i).ref;
    return SupplierDto(
      quantity: ref.quantity,
      quantityPrice: ref.quantityPrice,
      purchasedQuantity: ref.purchasedQuantity,
      purchasedQuantityPrice: ref.purchasedQuantityPrice,
    );
  });

  // حرّر الذاكرة اللي خصصناها عبر calloc
  calloc.free(quantityPtr);
  calloc.free(quantityPricePtr);

  // حرّر الذاكرة اللي رجعتها الـ C++ (الدالة تحررها في native)
  _freeSuppliers(suppliersPtr);

  return suppliers;
}

/// =====================
/// leaderboard
/// =====================
/// ملاحظة: لازم تضيف في C++ دالة freeRatios(double* ptr) تستخدم delete[]
typedef LeaderboardNative =
    Pointer<Double> Function(
      Int32 supplierCount,
      Pointer<Int32> quantity,
      Pointer<Int32> quantityPrice,
    );
typedef LeaderboardDart =
    Pointer<Double> Function(
      int supplierCount,
      Pointer<Int32> quantity,
      Pointer<Int32> quantityPrice,
    );
final LeaderboardDart _leaderboard = nativeLib
    .lookup<NativeFunction<LeaderboardNative>>('leaderboard')
    .asFunction();

typedef FreeRatiosNative = Void Function(Pointer<Double>);
typedef FreeRatiosDart = void Function(Pointer<Double>);
final FreeRatiosDart _freeRatios = nativeLib
    .lookup<NativeFunction<FreeRatiosNative>>('freeRatios')
    .asFunction();

List<double> leaderboard(List<int> quantity, List<int> quantityPrice) {
  final int count = quantity.length;
  final Pointer<Int32> quantityPtr = calloc<Int32>(count);
  final Pointer<Int32> quantityPricePtr = calloc<Int32>(count);

  for (int i = 0; i < count; i++) {
    quantityPtr[i] = quantity[i];
    quantityPricePtr[i] = quantityPrice[i];
  }

  final Pointer<Double> ratioPtr = _leaderboard(
    count,
    quantityPtr,
    quantityPricePtr,
  );

  final List<double> ratios = List.generate(
    count,
    (i) => ratioPtr.elementAt(i).value,
  );

  calloc.free(quantityPtr);
  calloc.free(quantityPricePtr);

  // حرّر الذاكرة اللي أنشأتها في C++ (new[])
  _freeRatios(ratioPtr);

  return ratios;
}

/// =====================
/// calculateTotalQuantity
/// =====================
typedef CalculateTotalQuantityNative =
    Double Function(
      Int32 budget,
      Pointer<Int32> quantity,
      Pointer<Int32> quantityPrice,
      Int32 supplierCount,
    );
typedef CalculateTotalQuantityDart =
    double Function(
      int budget,
      Pointer<Int32> quantity,
      Pointer<Int32> quantityPrice,
      int supplierCount,
    );
final CalculateTotalQuantityDart _calculateTotalQuantity = nativeLib
    .lookup<NativeFunction<CalculateTotalQuantityNative>>(
      'calculateTotalQuantity',
    )
    .asFunction();

double calculateTotalQuantity(
  int budget,
  List<int> quantity,
  List<int> quantityPrice,
) {
  final int count = quantity.length;
  final Pointer<Int32> quantityPtr = calloc<Int32>(count);
  final Pointer<Int32> quantityPricePtr = calloc<Int32>(count);

  for (int i = 0; i < count; i++) {
    quantityPtr[i] = quantity[i];
    quantityPricePtr[i] = quantityPrice[i];
  }

  final double total = _calculateTotalQuantity(
    budget,
    quantityPtr,
    quantityPricePtr,
    count,
  );

  calloc.free(quantityPtr);
  calloc.free(quantityPricePtr);

  return total;
}
