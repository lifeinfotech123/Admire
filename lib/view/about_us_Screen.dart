import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/api_provider.dart';
// import 'api_provider.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
// import 'api_provider.dart';

import 'package:flutter_html/flutter_html.dart';

class AboutUsScreen extends StatefulWidget {
  const AboutUsScreen({super.key});

  @override
  State<AboutUsScreen> createState() => _AboutUsScreenState();
}

class _AboutUsScreenState extends State<AboutUsScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      Provider.of<ApiProvider>(context, listen: false).fetchPrivacyPolicy();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Privacy Policy'), backgroundColor: Colors.cyan),
      body: Consumer<ApiProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator(
              color: Color(0xFF0097A7),
              strokeWidth: 3.0,
            ),);
          }
          if (provider.privacyDescription.isEmpty) {
            return const Center(child: Text('Failed to load policy'));
          }

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: ListView(
              children: [
                Text(
                  provider.privacyTitle,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 16),
                Html(data: provider.privacyDescription),
              ],
            ),
          );
        },
      ),
    );
  }

}
