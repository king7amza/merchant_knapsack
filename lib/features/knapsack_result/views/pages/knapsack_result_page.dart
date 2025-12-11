import 'package:flutter/material.dart';
import 'package:merchant_knapsack/features/knapsack_result/services/knapsack_services.dart';
import 'package:merchant_knapsack/features/knapsack_result/views/widgets/leader_board_widget.dart';
import 'package:merchant_knapsack/features/knapsack_result/views/widgets/suppliers_bundle_widget.dart';
import 'package:merchant_knapsack/features/knapsack_result/views/widgets/total_results_widget.dart';
import 'package:merchant_knapsack/native/models/supplier_ffi_model.dart';

class KnapsackResultPage extends StatelessWidget {
  final List<String> suppliersName;
  final int budget;
  final List<int> quantity;
  final List<int> price;
  final int supplierCount;
  const KnapsackResultPage({
    super.key,
    required this.suppliersName,
    required this.budget,
    required this.quantity,
    required this.price,
    required this.supplierCount,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final knapsackService = KnapsackService();
    final totalPrice = knapsackService.calculateTotalPrice(
      budget: budget,
      quantities: quantity,
      prices: price,
    );
    final totalQuantity = knapsackService.calculateTotalQuantity(
      budget: budget,
      quantities: quantity,
      prices: price,
    );
    return Scaffold(
      appBar: AppBar(title: const Text('Knapsack Result')),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: size.width * 0.05,
            vertical: size.height * 0.05,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Leaderboard",
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              ListView.separated(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: supplierCount,
                itemBuilder: (context, index) {
                  final SupplierFfiModel supplier = (knapsackService
                      .getSuppliers(
                        budget: budget,
                        quantities: quantity,
                        prices: price,
                        names: suppliersName,
                      ))[index];
                  final supplierName = supplier.name;
                  final ratio = supplier.ratio.toStringAsFixed(2);
                  return LeaderBoardWidget(
                    supplierName: supplierName,
                    ratio: ratio,
                    supplierNumber: index + 1,
                  );
                },
                separatorBuilder: (context, index) => const Divider(
                  indent: 20.0,
                  endIndent: 20.0,
                  height: 16.0,
                  color: Colors.black,
                  thickness: 1.0,
                ),
              ),
              Text(
                "Best Solution",
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              Text(
                "this is the best method to get largest quantity of items with your budget",
                style: Theme.of(
                  context,
                ).textTheme.headlineSmall!.copyWith(color: Colors.grey),
              ),
              ListView.separated(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: supplierCount,
                itemBuilder: (context, index) {
                  final SupplierFfiModel supplier = (knapsackService
                      .getSuppliers(
                        budget: budget,
                        quantities: quantity,
                        prices: price,
                        names: suppliersName,
                      ))[index];
                  return SuppliersBundleWidget(
                    supplier: supplier,
                    supplierNumber: index + 1,
                  );
                },
                separatorBuilder: (context, index) => const Divider(
                  height: 16.0,
                  color: Colors.black,
                  thickness: 1.0,
                ),
              ),
              const Divider(height: 16.0, color: Colors.black, thickness: 1.0),
              TotalResultsWidget(totalPrice: totalPrice, totalQuantity: totalQuantity,),
            ],
          ),
        ),
      ),
    );
  }
}

/*       price    quantities  ratio
1 ali      300         200    0.67 

2 mohamed  200         100    0.50

3 ahmed   300         100     0.33

550
*/
