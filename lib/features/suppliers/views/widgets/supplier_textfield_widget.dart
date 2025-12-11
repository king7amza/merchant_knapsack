import 'package:flutter/material.dart';
import 'package:merchant_knapsack/features/suppliers/models/supplier_input_model.dart';

class SupplierTextfieldWidget extends StatelessWidget {
  final SupplierInputModel supplier;
  final int supplierNumber;
  const SupplierTextfieldWidget({
    super.key,
    required this.supplierNumber,
    required this.supplier,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Supplier $supplierNumber',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        SizedBox(height: 10),
        TextField(
          decoration: InputDecoration(
            labelText: 'Supplier Name',
            hintText: 'Enter supplier name',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.0),
            ),
          ),
          keyboardType: TextInputType.text,
          onChanged: (value) => supplier.name = value,
        ),
        SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: TextField(
                decoration: InputDecoration(
                  labelText: 'Price',
                  hintText: 'Enter price',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
                keyboardType: TextInputType.number,
                onChanged: (value) => supplier.price = int.parse(value),
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: TextField(
                decoration: InputDecoration(
                  labelText: 'Quantity',
                  hintText: 'Enter quantity',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
                keyboardType: TextInputType.number,
                onChanged: (value) => supplier.quantity = int.parse(value),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
