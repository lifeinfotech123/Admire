import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../provider/api_provider.dart';

class TransactionHistoryScreen extends StatelessWidget {
  const TransactionHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final iconTheme = theme.iconTheme;

    return ChangeNotifierProvider(
      create: (_) => ApiProvider()..transitionHistory(),
      child: Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        appBar: AppBar(
          iconTheme: const IconThemeData(color: Colors.white),
          title: Text(
            'Transaction History',
            style: TextStyle(color: Colors.white),
          ),
          centerTitle: true,
          backgroundColor: Colors.cyan,
          elevation: theme.appBarTheme.elevation,

        ),
        body: Consumer<ApiProvider>(
          builder: (context, provider, _) {
            if (provider.isLoading) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircularProgressIndicator(
                      color: theme.primaryColor,
                      strokeWidth: 3.0,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Loading transactions...',
                      style: textTheme.bodyMedium?.copyWith(
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              );
            }

            final transactions = provider.transitionHistoryModel?.transactions ?? [];

            if (transactions.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/images/no_transactions.png',
                      height: 150,
                      width: 150,
                      errorBuilder: (context, error, stackTrace) => Icon(
                        Icons.receipt_long_rounded,
                        size: 100,
                        color: Colors.grey.shade300,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'No Transactions Yet',
                      style: textTheme.headlineSmall?.copyWith(
                        color: Colors.grey.shade800,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Your transaction history will appear here',
                      style: textTheme.bodyMedium?.copyWith(
                        color: Colors.grey.shade600,
                      ),
                    ),
                    const SizedBox(height: 32),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: theme.primaryColor,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: Text(
                        'Add Money',
                        style: textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }

            return Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: transactions.length,
                    itemBuilder: (context, index) {
                      final txn = transactions[index];
                      final formattedDate = txn.createdAt != null
                          ? DateFormat('MMM d, yyyy • h:mm a').format(DateTime.parse(txn.createdAt!))
                          : 'Unknown date';
                      final formattedAmount = NumberFormat.currency(
                        symbol: '₹',
                        decimalDigits: 2,
                      ).format(txn.amount ?? 0);

                      IconData transactionIcon;
                      Color iconBackgroundColor;
                      Color categoryColor;

                      if (txn.name != null) {
                        if (txn.name!.toLowerCase().contains('refund')) {
                          transactionIcon = Icons.replay_rounded;
                          iconBackgroundColor = Colors.orange.shade100;
                          categoryColor = Colors.orange;
                        } else if (txn.amount != null && txn.amount! >= 0) {
                          transactionIcon = Icons.arrow_downward_rounded;
                          iconBackgroundColor = Colors.cyan.shade100;
                          categoryColor = Colors.cyan;
                        } else {
                          transactionIcon = Icons.arrow_upward_rounded;
                          iconBackgroundColor = Colors.red.shade100;
                          categoryColor = Colors.red;
                        }
                      } else {
                        transactionIcon = Icons.swap_horiz_rounded;
                        iconBackgroundColor = Colors.blue.shade100;
                        categoryColor = Colors.blue;
                      }

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: Stack(
                          children: [
                            Container(
                              margin: const EdgeInsets.only(left: 6),
                              decoration: BoxDecoration(
                                color: theme.cardColor,
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.1),
                                    blurRadius: 8,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(16),
                                child: InkWell(
                                  onTap: () {},
                                  child: Padding(
                                    padding: const EdgeInsets.fromLTRB(32, 16, 16, 16),
                                    child: Row(
                                      children: [
                                        Container(
                                          height: 35,
                                          width: 35,
                                          decoration: BoxDecoration(
                                            color: iconBackgroundColor,
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                          child: Icon(
                                            transactionIcon,
                                            color: Colors.cyan,
                                            size: 20,
                                          ),
                                        ),
                                        const SizedBox(width: 16),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                txn.name ?? 'Transaction',
                                                style: textTheme.bodyLarge?.copyWith(
                                                  fontWeight: FontWeight.w600,
                                                  color: Colors.grey.shade800,
                                                ),
                                              ),
                                              const SizedBox(height: 4),
                                              Row(
                                                children: [
                                                  Icon(Icons.access_time_rounded, size: 14, color: Colors.grey.shade500),
                                                  const SizedBox(width: 4),
                                                  Text(
                                                    formattedDate,
                                                    style: textTheme.bodySmall?.copyWith(
                                                      fontSize: 8,
                                                      color: Colors.grey.shade500,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              if (txn.paymentGateway != null && txn.paymentGateway!.isNotEmpty)
                                                Padding(
                                                  padding: const EdgeInsets.only(top: 4),
                                                  child: Container(
                                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                                    decoration: BoxDecoration(
                                                      color: Colors.grey.shade100,
                                                      borderRadius: BorderRadius.circular(12),
                                                    ),
                                                    child: Text(
                                                      txn.paymentGateway!,
                                                      style: textTheme.labelMedium?.copyWith(
                                                        color: Colors.grey.shade700,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                            ],
                                          ),
                                        ),
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                          decoration: BoxDecoration(
                                            color: txn.amount != null && txn.amount! >= 0
                                                ? Colors.green.shade50
                                                : Colors.red.shade50,
                                            borderRadius: BorderRadius.circular(20),
                                          ),
                                          child: Text(
                                            formattedAmount,
                                            style: textTheme.bodyLarge?.copyWith(
                                              fontWeight: FontWeight.bold,
                                              color: txn.amount != null && txn.amount! >= 0
                                                  ? Colors.green.shade700
                                                  : Colors.red.shade700,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              left: 0,
                              top: 0,
                              bottom: 0,
                              child: Container(
                                width: 10,
                                decoration: BoxDecoration(
                                  color: categoryColor,
                                  borderRadius: const BorderRadius.only(
                                    topLeft: Radius.circular(8),
                                    bottomLeft: Radius.circular(8),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
