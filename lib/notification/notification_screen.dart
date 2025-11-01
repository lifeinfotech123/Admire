import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

import '../provider/api_provider.dart';
import '../resources/color.dart';

// Your models and ApiProvider remain unchanged...

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  late Future<void> _notificationFuture;

  @override
  void initState() {
    super.initState();
    _notificationFuture = Provider.of<ApiProvider>(context, listen: false).getNotification();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    return Scaffold(
      appBar: AppBar(
        iconTheme: theme.appBarTheme.iconTheme,
        elevation: 0,
        centerTitle: true,
        backgroundColor:Colors.cyan,
        title: Text(
          'Notifications',
          style: theme.appBarTheme.titleTextStyle,
        ),
      ),
      body: FutureBuilder<void>(
        future: _notificationFuture,
        builder: (context, snapshot) {
          final provider = Provider.of<ApiProvider>(context);

          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(color: AppColors.cyan, strokeWidth: 3.0),
                  const SizedBox(height: 16),
                  Text(
                    'Loading notifications...',
                    style: textTheme.bodyMedium?.copyWith(
                      color: AppColors.cyan,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            );
          }

          final notifications = provider.getNotificationModel?.notifications;

          if (notifications == null || notifications.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.notifications_off_outlined, size: 80, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text('No notifications yet', style: textTheme.titleMedium?.copyWith(color: Colors.grey[700])),
                  const SizedBox(height: 8),
                  Text(
                    'You\'ll see notifications here when they arrive',
                    style: textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 12),
            itemCount: notifications.length,
            itemBuilder: (context, index) {
              final notification = notifications[index];
              String timeAgo = notification.createdAt ?? '';
              try {
                if (notification.createdAt != null) {
                  final DateTime notificationTime = DateTime.parse(notification.createdAt!);
                  final Duration difference = DateTime.now().difference(notificationTime);

                  if (difference.inMinutes < 60) {
                    timeAgo = '${difference.inMinutes}m ago';
                  } else if (difference.inHours < 24) {
                    timeAgo = '${difference.inHours}h ago';
                  } else if (difference.inDays < 30) {
                    timeAgo = '${difference.inDays}d ago';
                  } else {
                    timeAgo = '${notificationTime.day}/${notificationTime.month}/${notificationTime.year}';
                  }
                }
              } catch (_) {}

              return Card(
                elevation: 0.5,
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  leading: CircleAvatar(
                    backgroundColor: Colors.cyan[100],
                    child: Icon(Icons.notifications_outlined, color: AppColors.cyan),
                  ),
                  title: Text(notification.title ?? 'No Title', style: textTheme.titleMedium),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 6),
                      Text(notification.message ?? 'No Message', style: textTheme.bodyMedium?.copyWith(color: Colors.grey[600])),
                      const SizedBox(height: 8),
                      Text(
                        timeAgo,
                        style: textTheme.bodySmall?.copyWith(fontStyle: FontStyle.italic),
                      ),
                    ],
                  ),
                  trailing: Icon(Icons.chevron_right, color: Colors.grey[400]),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Notification: ${notification.title}'),
                        backgroundColor: AppColors.cyan,
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
