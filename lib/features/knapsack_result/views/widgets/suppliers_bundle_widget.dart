import 'package:flutter/material.dart';
import 'package:merchant_knapsack/native/models/supplier_ffi_model.dart';

class SuppliersBundleWidget extends StatelessWidget {
  final SupplierFfiModel supplier;
  final int supplierNumber;
  const SuppliersBundleWidget({
    super.key,
    required this.supplier,
    required this.supplierNumber,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: size.height * 0.01,
      ),
      child: Container(
        width: size.width * 0.8,
        height: size.height * 0.2,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10.0),
          border: Border.all(color: Colors.black, width: 1.0),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(
                      "Supplier ${supplier.name}",
                      style: Theme.of(context).textTheme.headlineSmall!
                          .copyWith(fontSize: size.height * 0.02),
                    ),
                    Text(
                      " offer's",
                      style: Theme.of(context).textTheme.headlineSmall!
                          .copyWith(fontSize: size.height * 0.02),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Text(
                          "Price",
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        Text(
                          "${supplier.quantityPrice}",
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ],
                    ),
                    SizedBox(width: 30.0),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Text(
                          "quantity",
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        SizedBox(width: 30.0),
                        Text(
                          "${supplier.quantity}",
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            Divider(height: 16.0, color: Colors.black, thickness: 1.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text(
                  "you will buy",
                  style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                    fontSize: size.height * 0.02,
                  ),
                ),
                Row(
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Text(
                          "Price",
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        Text(
                          "${supplier.purchasedQuantityPrice}",
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ],
                    ),
                    SizedBox(width: 30.0),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Text(
                          "quantity",
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        SizedBox(width: 30.0),
                        Text(
                          "${supplier.purchasedQuantity}",
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
