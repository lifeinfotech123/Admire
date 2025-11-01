import 'package:flutter/material.dart';
import 'package:olx_india/components/custom_appbar.dart';
import 'package:olx_india/components/custom_texfield.dart';
import 'package:olx_india/components/main_app_button.dart';
import 'package:olx_india/view/plan/plan_playment_provider.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
class PlanPaymentScreen extends StatefulWidget {
  final String planId;
  const PlanPaymentScreen({super.key, required this.planId});

  @override
  _PlanPaymentScreenState createState() => _PlanPaymentScreenState();
}

class _PlanPaymentScreenState extends State<PlanPaymentScreen> {
  final TextEditingController amountController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final paymentProvider = Provider.of<PlanPaymentProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(title: const Text('Payment')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Enter Amount',
                prefixIcon: Icon(Icons.payment),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                double? amount = double.tryParse(amountController.text);
                if (amount != null && amount > 0) {
                  paymentProvider.openCheckout(amount, widget.planId);
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Please enter a valid amount')),
                  );
                }
              },
              child: const Text('Pay Now'),
            ),
          ],
        ),
      ),
    );
  }
}
