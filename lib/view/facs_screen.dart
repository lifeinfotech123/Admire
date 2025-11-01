import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/api_provider.dart';
class FAQsScreen extends StatelessWidget {
  const FAQsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ApiProvider()..getFAQs(),
      child: Scaffold(

        appBar: AppBar(title: const Text('FAQs',style: const TextStyle(color: Colors.white),),backgroundColor: Colors.cyan,
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        body: Consumer<ApiProvider>(
          builder: (context, provider, _) {
            if (provider.isLoading) {
              return const Center(child: CircularProgressIndicator(
                color: Color(0xFF0097A7),
                strokeWidth: 3.0,
              ),);
            }

            final faqs = provider.faqsModel?.faqs ?? [];

            if (faqs.isEmpty) {
              return const Center(child: Text("No FAQs available."));
            }

            return ListView.builder(
              itemCount: faqs.length,
              itemBuilder: (context, index) {
                final faq = faqs[index];
                return ExpansionTile(
                  title: Text(faq.question ?? "No question"),
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(faq.answer ?? "No answer"),
                    ),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }
}