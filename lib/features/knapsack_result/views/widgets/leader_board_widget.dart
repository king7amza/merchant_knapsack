import 'package:flutter/material.dart';

class LeaderBoardWidget extends StatelessWidget {
  final String supplierName;
  final int supplierNumber;
  final String ratio;
  const LeaderBoardWidget({
    super.key,
    required this.ratio,
    required this.supplierNumber,
    required this.supplierName,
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
        height: size.height * 0.05,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10.0),
          border: Border.all(color: supplierNumber == 1 ? Colors.orangeAccent : Colors.black, width: 1.0),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [Text("$supplierNumber"), Text(supplierName), Text(ratio)],
        ),
      ),
    );
  }
}
