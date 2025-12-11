// import 'dart:ffi';
// import 'dart:io';
// import 'package:ffi/ffi.dart';
// import 'package:merchant_knapsack/native/models/supplier_ffi_model.dart';

// /// تعريف الـ struct (قراءة فقط من native memory)
// base class Supplier extends Struct {
//   @Int32()
//   external int quantity;

//   @Int32()
//   external int quantityPrice;

//   @Int32()
//   external int purchasedQuantity;

//   @Int32()
//   external int purchasedQuantityPrice;
// }

// /// تحميل المكتبة
// final DynamicLibrary nativeLib = Platform.isAndroid
//     ? DynamicLibrary.open("libknapsack.so")
//     : DynamicLibrary.process();

// /// =====================
// /// getSuppliers
// /// =====================
// typedef GetSuppliersNative =
//     Pointer<Supplier> Function(
//       Int32 budget,
//       Int32 supplierCount,
//       Pointer<Int32> quantity,
//       Pointer<Int32> quantityPrice,
//     );
// typedef GetSuppliersDart =
//     Pointer<Supplier> Function(
//       int budget,
//       int supplierCount,
//       Pointer<Int32> quantity,
//       Pointer<Int32> quantityPrice,
//     );
// final GetSuppliersDart _getSuppliers = nativeLib
//     .lookup<NativeFunction<GetSuppliersNative>>('getSuppliers')
//     .asFunction();

// typedef FreeSuppliersNative = Void Function(Pointer<Supplier>);
// typedef FreeSuppliersDart = void Function(Pointer<Supplier>);
// final FreeSuppliersDart _freeSuppliers = nativeLib
//     .lookup<NativeFunction<FreeSuppliersNative>>('freeSuppliers')
//     .asFunction();

// typedef CalculateTotalPriceNative =
//     Double Function(
//       Int32 budget,
//       Pointer<Int32> quantity,
//       Pointer<Int32> quantityPrice,
//       Int32 supplierCount,
//     );

// typedef CalculateTotalPriceDart =
//     double Function(
//       int budget,
//       Pointer<Int32> quantity,
//       Pointer<Int32> quantityPrice,
//       int supplierCount,
//     );
// final CalculateTotalPriceDart _calculateTotalPrice = nativeLib
//     .lookup<NativeFunction<CalculateTotalPriceNative>>('calculateTotalPrice')
//     .asFunction();

// double calculateTotalPriceFFi(
//   int budget,
//   List<int> quantity,
//   List<int> quantityPrice,
// ) {
//   final int count = quantity.length;
//   final Pointer<Int32> qPtr = calloc<Int32>(count);
//   final Pointer<Int32> pPtr = calloc<Int32>(count);

//   for (int i = 0; i < count; i++) {
//     qPtr[i] = quantity[i];
//     pPtr[i] = quantityPrice[i];
//   }

//   final total = _calculateTotalPrice(budget, qPtr, pPtr, count);

//   calloc.free(qPtr);
//   calloc.free(pPtr);

//   return total;
// }

// /// دالة Dart المرتّبة اللي ترجع DTOs
// List<SupplierFfiModel> getSuppliersFFi(
//   int budget,
//   List<int> quantity,
//   List<int> quantityPrice,
// ) {
//   final int count = quantity.length;
//   final Pointer<Int32> quantityPtr = calloc<Int32>(count);
//   final Pointer<Int32> quantityPricePtr = calloc<Int32>(count);

//   for (int i = 0; i < count; i++) {
//     quantityPtr[i] = quantity[i];
//     quantityPricePtr[i] = quantityPrice[i];
//   }

//   final Pointer<Supplier> suppliersPtr = _getSuppliers(
//     budget,
//     count,
//     quantityPtr,
//     quantityPricePtr,
//   );

//   final List<SupplierFfiModel> suppliers = List.generate(count, (i) {
//     final ref = suppliersPtr.elementAt(i).ref;
//     return SupplierFfiModel(
//       quantity: ref.quantity,
//       quantityPrice: ref.quantityPrice,
//       purchasedQuantity: ref.purchasedQuantity,
//       purchasedQuantityPrice: ref.purchasedQuantityPrice,
//     );
//   });

//   // حرّر الذاكرة اللي خصصناها عبر calloc
//   calloc.free(quantityPtr);
//   calloc.free(quantityPricePtr);

//   // حرّر الذاكرة اللي رجعتها الـ C++ (الدالة تحررها في native)
//   _freeSuppliers(suppliersPtr);

//   return suppliers;
// }

// /// =====================
// /// leaderboard
// /// =====================
// /// ملاحظة: لازم تضيف في C++ دالة freeRatios(double* ptr) تستخدم delete[]
// typedef LeaderboardNative =
//     Pointer<Double> Function(
//       Int32 supplierCount,
//       Pointer<Int32> quantity,
//       Pointer<Int32> quantityPrice,
//     );
// typedef LeaderboardDart =
//     Pointer<Double> Function(
//       int supplierCount,
//       Pointer<Int32> quantity,
//       Pointer<Int32> quantityPrice,
//     );
// final LeaderboardDart _leaderboard = nativeLib
//     .lookup<NativeFunction<LeaderboardNative>>('leaderboard')
//     .asFunction();

// typedef FreeRatiosNative = Void Function(Pointer<Double>);
// typedef FreeRatiosDart = void Function(Pointer<Double>);
// final FreeRatiosDart _freeRatios = nativeLib
//     .lookup<NativeFunction<FreeRatiosNative>>('freeRatios')
//     .asFunction();

// List<double> leaderboardFFi(List<int> quantity, List<int> quantityPrice) {
//   final int count = quantity.length;
//   final Pointer<Int32> quantityPtr = calloc<Int32>(count);
//   final Pointer<Int32> quantityPricePtr = calloc<Int32>(count);

//   for (int i = 0; i < count; i++) {
//     quantityPtr[i] = quantity[i];
//     quantityPricePtr[i] = quantityPrice[i];
//   }

//   final Pointer<Double> ratioPtr = _leaderboard(
//     count,
//     quantityPtr,
//     quantityPricePtr,
//   );

//   final List<double> ratios = List.generate(
//     count,
//     (i) => ratioPtr.elementAt(i).value,
//   );

//   calloc.free(quantityPtr);
//   calloc.free(quantityPricePtr);

//   // حرّر الذاكرة اللي أنشأتها في C++ (new[])
//   _freeRatios(ratioPtr);

//   return ratios;
// }

// /// =====================
// /// calculateTotalQuantity
// /// =====================
// typedef CalculateTotalQuantityNative =
//     Double Function(
//       Int32 budget,
//       Pointer<Int32> quantity,
//       Pointer<Int32> quantityPrice,
//       Int32 supplierCount,
//     );
// typedef CalculateTotalQuantityDart =
//     double Function(
//       int budget,
//       Pointer<Int32> quantity,
//       Pointer<Int32> quantityPrice,
//       int supplierCount,
//     );
// final CalculateTotalQuantityDart _calculateTotalQuantity = nativeLib
//     .lookup<NativeFunction<CalculateTotalQuantityNative>>(
//       'calculateTotalQuantity',
//     )
//     .asFunction();

// double calculateTotalQuantityFFi(
//   int budget,
//   List<int> quantity,
//   List<int> quantityPrice,
// ) {
//   final int count = quantity.length;
//   final Pointer<Int32> quantityPtr = calloc<Int32>(count);
//   final Pointer<Int32> quantityPricePtr = calloc<Int32>(count);

//   for (int i = 0; i < count; i++) {
//     quantityPtr[i] = quantity[i];
//     quantityPricePtr[i] = quantityPrice[i];
//   }

//   final double total = _calculateTotalQuantity(
//     budget,
//     quantityPtr,
//     quantityPricePtr,
//     count,
//   );

//   calloc.free(quantityPtr);
//   calloc.free(quantityPricePtr);

//   return total;
// }


import 'dart:ffi';
import 'dart:io';
import 'package:ffi/ffi.dart';
import 'package:merchant_knapsack/native/models/supplier_ffi_model.dart';

/// تعريف الـ struct (قراءة فقط من native memory)
base class Supplier extends Struct {
  @Array(32)
  external Array<Uint8> name;

  @Int32()
  external int quantity;

  @Int32()
  external int quantityPrice;

  @Double()
  external double itemsPerCurrency;

  @Int32()
  external int purchasedQuantity;

  @Int32()
  external int purchasedQuantityPrice;

  /// دالة مساعدة لتحويل الاسم لـ String
  String get nameString {
    final bytes = <int>[];
    for (int i = 0; i < 32; i++) {
      final byte = name[i];
      if (byte == 0) break;
      bytes.add(byte);
    }
    return String.fromCharCodes(bytes);
  }
}

/// تحميل المكتبة
final DynamicLibrary nativeLib = Platform.isAndroid
    ? DynamicLibrary.open("libknapsack.so")
    : DynamicLibrary.process();

// =====================
// getSuppliers (المعدّل ليتلقى الأسماء)
// =====================
typedef GetSuppliersNative = Pointer<Supplier> Function(
  Int32 budget,
  Int32 supplierCount,
  Pointer<Int32> quantity,
  Pointer<Int32> quantityPrice,
  Pointer<Pointer<Utf8>> names,
);

typedef GetSuppliersDart = Pointer<Supplier> Function(
  int budget,
  int supplierCount,
  Pointer<Int32> quantity,
  Pointer<Int32> quantityPrice,
  Pointer<Pointer<Utf8>> names,
);

final GetSuppliersDart _getSuppliers = nativeLib
    .lookup<NativeFunction<GetSuppliersNative>>('getSuppliers')
    .asFunction();

typedef FreeSuppliersNative = Void Function(Pointer<Supplier>);
typedef FreeSuppliersDart = void Function(Pointer<Supplier>);
final FreeSuppliersDart _freeSuppliers = nativeLib
    .lookup<NativeFunction<FreeSuppliersNative>>('freeSuppliers')
    .asFunction();

/// دالة Dart المعدّلة لتتلقى الأسماء
List<SupplierFfiModel> getSuppliersFFi({
  required int budget,
  required List<int> quantities,
  required List<int> prices,
  required List<String> names,
}) {
  final int count = quantities.length;

  // تخصيص مؤشرات الكمية والسعر
  final Pointer<Int32> quantityPtr = calloc<Int32>(count);
  final Pointer<Int32> pricePtr = calloc<Int32>(count);
  for (int i = 0; i < count; i++) {
    quantityPtr[i] = quantities[i];
    pricePtr[i] = prices[i];
  }

  // تخصيص مؤشرات الأسماء
  final List<Pointer<Utf8>> namePointers = [];
  final Pointer<Pointer<Utf8>> namesPtr = calloc<Pointer<Utf8>>(count);
  for (int i = 0; i < count; i++) {
    final namePtr = names[i].toNativeUtf8();
    namePointers.add(namePtr);
    namesPtr[i] = namePtr;
  }

  // استدعاء الدالة
  final Pointer<Supplier> suppliersPtr = _getSuppliers(
    budget,
    count,
    quantityPtr,
    pricePtr,
    namesPtr,
  );

  // تحويل النتائج
  final List<SupplierFfiModel> suppliers = List.generate(count, (i) {
    final ref = suppliersPtr.elementAt(i).ref;
    return SupplierFfiModel(
      name: ref.nameString,
      quantity: ref.quantity,
      quantityPrice: ref.quantityPrice,
      ratio: ref.itemsPerCurrency,
      purchasedQuantity: ref.purchasedQuantity,
      purchasedQuantityPrice: ref.purchasedQuantityPrice,
    );
  });

  // تحرير الذاكرة
  calloc.free(quantityPtr);
  calloc.free(pricePtr);
  calloc.free(namesPtr);
  for (final ptr in namePointers) {
    calloc.free(ptr);
  }
  _freeSuppliers(suppliersPtr);

  return suppliers;
}

// =====================
// calculateTotalPrice (مش متأثر بالأسماء)
// =====================
typedef CalculateTotalPriceNative = Double Function(
  Int32 budget,
  Pointer<Int32> quantity,
  Pointer<Int32> quantityPrice,
  Int32 supplierCount,
);

typedef CalculateTotalPriceDart = double Function(
  int budget,
  Pointer<Int32> quantity,
  Pointer<Int32> quantityPrice,
  int supplierCount,
);

final CalculateTotalPriceDart _calculateTotalPrice = nativeLib
    .lookup<NativeFunction<CalculateTotalPriceNative>>('calculateTotalPrice')
    .asFunction();

double calculateTotalPriceFFi(
  int budget,
  List<int> quantity,
  List<int> quantityPrice,
) {
  final count = quantity.length;
  final qPtr = calloc<Int32>(count);
  final pPtr = calloc<Int32>(count);

  for (int i = 0; i < count; i++) {
    qPtr[i] = quantity[i];
    pPtr[i] = quantityPrice[i];
  }

  final total = _calculateTotalPrice(budget, qPtr, pPtr, count);

  calloc.free(qPtr);
  calloc.free(pPtr);

  return total;
}

// =====================
// calculateTotalQuantity (مش متأثر)
// =====================
typedef CalculateTotalQuantityNative = Double Function(
  Int32 budget,
  Pointer<Int32> quantity,
  Pointer<Int32> quantityPrice,
  Int32 supplierCount,
);

typedef CalculateTotalQuantityDart = double Function(
  int budget,
  Pointer<Int32> quantity,
  Pointer<Int32> quantityPrice,
  int supplierCount,
);

final CalculateTotalQuantityDart _calculateTotalQuantity = nativeLib
    .lookup<NativeFunction<CalculateTotalQuantityNative>>('calculateTotalQuantity')
    .asFunction();

double calculateTotalQuantityFFi(
  int budget,
  List<int> quantity,
  List<int> quantityPrice,
) {
  final count = quantity.length;
  final qPtr = calloc<Int32>(count);
  final pPtr = calloc<Int32>(count);

  for (int i = 0; i < count; i++) {
    qPtr[i] = quantity[i];
    pPtr[i] = quantityPrice[i];
  }

  final total = _calculateTotalQuantity(budget, qPtr, pPtr, count);

  calloc.free(qPtr);
  calloc.free(pPtr);

  return total;
}