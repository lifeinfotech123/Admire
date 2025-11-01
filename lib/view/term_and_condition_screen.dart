import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/api_provider.dart';
// import 'api_provider.dart';

class TermsAndConditionsScreen extends StatelessWidget {
  const TermsAndConditionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Terms and Conditions',style: TextStyle(color: Colors.white),),backgroundColor: Colors.cyan,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: FutureBuilder(
        future: Provider.of<ApiProvider>(context, listen: false).fetchTermsAndConditions(),
        builder: (context, snapshot) {
          return Consumer<ApiProvider>(
            builder: (context, provider, _) {
              if (provider.isLoading) {
                return const Center(child: CircularProgressIndicator(
                  color: Color(0xFF0097A7),
                  strokeWidth: 3.0,
                ),);
              }
              if (provider.terms == null) {
                return const Center(child: Text('Failed to load terms'));
              }
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: SingleChildScrollView(child: Text(provider.terms!.description)),
              );
            },
          );
        },
      ),
    );
  }
}
