import 'package:flutter/material.dart';
import 'package:merchant_knapsack/features/suppliers/views/pages/suppliers_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final supplierCountController = TextEditingController();
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      appBar: AppBar(title: Text('Knapsack')),
      body: Padding(
        padding: EdgeInsets.all(size.width * 0.05),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: supplierCountController,
              decoration: InputDecoration(
                labelText: 'Number of Suppliers',
                hintText: "Enter number of suppliers",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15.0),
                ),
              ),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: size.height * 0.09),
            ElevatedButton(
              onPressed: () {
                final supplierCount = int.parse(supplierCountController.text);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        SuppliersPage(supplierCount: supplierCount),
                  ),
                );
              },
              child: Text('Calculate'),
            ),
          ],
        ),
      ),
    );
  }
}

// Center(
//         child: ElevatedButton(
//           onPressed: () {
//             // ✅ الاستخدام السهل
//             final totalQuantity = calculateTotalQuantityFFi(
//               50, // capacity
//               [60, 100], // values
//               [10, 20], // weights
//             );
//             final totalPrice = calculateTotalPriceFFi(
//               50,
//               [60, 100],
//               [10, 20],
//             );
//             final ratios = leaderboardFFi([60, 100], [10, 20]);
//             final suppliers = getSuppliersFFi(50, [60, 100], [10, 20]);
//             suppliers.forEach((supplier) {
//               print(
//                 "quantity: ${supplier.quantity}, price: ${supplier.quantityPrice} purchased quantity: ${supplier.purchasedQuantity} purchased price: ${supplier.purchasedQuantityPrice}\n",
//               );
//             });
//             print(
//               "Leaderboard ratios = $ratios",
//             ); // Leaderboard ratios = [6.0, 5.0, 4.0]
//             print("total quantity = $totalQuantity"); // Maximum value = 240
//             print("total price = $totalPrice");
//           },
//           child: Text('Calculate'),
//         ),
//       ),
