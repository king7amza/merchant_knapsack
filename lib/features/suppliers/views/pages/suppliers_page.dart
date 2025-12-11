import 'package:flutter/material.dart';
import 'package:merchant_knapsack/features/knapsack_result/views/pages/knapsack_result_page.dart';
import 'package:merchant_knapsack/features/suppliers/models/supplier_input_model.dart';
import 'package:merchant_knapsack/features/suppliers/views/widgets/supplier_textfield_widget.dart';

class SuppliersPage extends StatefulWidget {
  final int supplierCount;
  const SuppliersPage({super.key, required this.supplierCount});

  @override
  State<SuppliersPage> createState() => _SuppliersPageState();
}

class _SuppliersPageState extends State<SuppliersPage> {
  final budgetController = TextEditingController();
  @override
  void initState() {
    super.initState();
    suppliers = List.generate(
      widget.supplierCount,
      (index) => SupplierInputModel(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      appBar: AppBar(title: Text('Suppliers')),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
            child: Column(
              children: [
                ListView.separated(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: widget.supplierCount,
                  itemBuilder: (context, index) {
                    return SupplierTextfieldWidget(
                      supplierNumber: index + 1,
                      supplier: suppliers[index],
                    );
                  },
                  separatorBuilder: (context, index) => Padding(
                    padding: EdgeInsets.symmetric(vertical: size.height * 0.02),
                    child: Divider(
                      height: 16.0,
                      color: Colors.black,
                      thickness: 1.0,
                    ),
                  ),
                ),
                SizedBox(height: size.height * 0.02),
                Divider(height: 16.0, color: Colors.black, thickness: 1.0),
                SizedBox(height: size.height * 0.02),
                TextField(
                  keyboardType: TextInputType.number,
                  controller: budgetController,
                  decoration: InputDecoration(
                    labelText: 'Budget',
                    hintText: 'Enter budget',
                    prefixIcon: Icon(Icons.attach_money),
                    suffixIcon: Icon(Icons.calculate),
                    suffixIconColor: Colors.black,
                    suffixStyle: TextStyle(color: Colors.black),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  ),
                ),
                SizedBox(height: size.height * 0.01),
                ElevatedButton(
                  onPressed: () {
                    List<String> suppliersName = [];
                    List<int> price = [];
                    List<int> quantity = [];
                    final budget = int.parse(budgetController.text);
                    for (var supplier in suppliers) {
                      suppliersName.add(supplier.name!);
                      price.add(supplier.price!);
                      quantity.add(supplier.quantity!);
                    }
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => KnapsackResultPage(
                          suppliersName: suppliersName,
                          budget: budget,
                          quantity: quantity,
                          price: price,
                          supplierCount: widget.supplierCount,
                        ),
                      ),
                    );
                  },
                  child: Text('Calculate'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
