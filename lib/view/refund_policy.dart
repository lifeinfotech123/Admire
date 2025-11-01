import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:provider/provider.dart';

import '../provider/api_provider.dart';

class RefundPolicyScreen extends StatefulWidget {
  const RefundPolicyScreen({super.key});

  @override
  State<RefundPolicyScreen> createState() => _RefundPolicyScreenState();
}

class _RefundPolicyScreenState extends State<RefundPolicyScreen> {
  @override
  void initState() {
    super.initState();
    Provider.of<ApiProvider>(context, listen: false).refundPolicy();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ApiProvider>(context);
    final refundModel = provider.refundPolicyModel;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Refund Policy',style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.cyan,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator(
        color: Color(0xFF0097A7),
        strokeWidth: 3.0,
      ),)
          : refundModel == null
          ? const Center(child: Text('Failed to load policy'))
          : Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            Text(
              refundModel.refundPolicy?.title ?? '',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            Html(
              data: refundModel.refundPolicy?.description ?? '',
              style: {
                "p": Style(
                  fontSize: FontSize(16),
                  color: Theme.of(context).textTheme.bodyMedium?.color,
                ),
              },
            ),
          ],
        ),
      ),
    );
  }
}
