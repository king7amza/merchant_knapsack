import 'package:flutter/material.dart';

class TotalResultsWidget extends StatelessWidget {
  final double totalPrice;
  final double totalQuantity;
  const TotalResultsWidget({
    super.key,
    required this.totalPrice,
    required this.totalQuantity,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 50.0,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.0),
        border: Border.all(color: Colors.black, width: 1.0),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Text("Total Price: $totalPrice"),
          Text("Total Quantity: ${totalQuantity.toStringAsFixed(2)}"),
        ],
      ),
    );
  }
}
