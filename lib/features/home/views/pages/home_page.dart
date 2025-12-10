import 'package:flutter/material.dart';
import 'package:merchant_knapsack/native/knapsack_ffi.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Knapsack')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            // ✅ الاستخدام السهل
            final totalQuantity = calculateTotalQuantity(
              50, // capacity
              [60, 100], // values
              [10, 20], // weights
            );
            final totalPrice = calculateTotalPrice(
              50,
              [60, 100],
              [10, 20],
            );
            final ratios = leaderboard([60, 100], [10, 20]);
            final suppliers = getSuppliers(50, [60, 100], [10, 20]);
            suppliers.forEach((supplier) {
              print(
                "quantity: ${supplier.quantity}, price: ${supplier.quantityPrice} purchased quantity: ${supplier.purchasedQuantity} purchased price: ${supplier.purchasedQuantityPrice}\n",
              );
            });
            print(
              "Leaderboard ratios = $ratios",
            ); // Leaderboard ratios = [6.0, 5.0, 4.0]
            print("total quantity = $totalQuantity"); // Maximum value = 240
            print("total price = $totalPrice");
          },
          child: Text('Calculate'),
        ),
      ),
    );
  }
}
