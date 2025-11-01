import 'package:flutter/material.dart';
import 'package:olx_india/view/dashboard/chat_screen.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../provider/api_provider.dart';

class ChatListScreen extends StatefulWidget {
  const ChatListScreen({super.key});

  @override
  _ChatListScreenState createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen> {
  String userId = '';
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ApiProvider>(context, listen: false).fetchChatProfiles();
    });
    _initialize();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _initialize() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      userId = prefs.getInt('user_id').toString() ?? '';
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.cyan.shade600,
        title: const Text(
          'Messages',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 24,
            color: Colors.white,
          ),
        ),

      ),

      body: Consumer<ApiProvider>(
        builder: (context, apiProvider, child) {
          if (apiProvider.isLoading) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(
                    color: Color(0xFF0097A7),
                    strokeWidth: 3.0,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Loading conversations...',
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            );
          }

          if (apiProvider.chatProfiles.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.chat_bubble_outline,
                    size: 80,
                    color: Colors.grey.shade400,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No conversations yet',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Start a new chat to connect',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            color: Colors.cyan.shade600,
            onRefresh: () async {
              await apiProvider.fetchChatProfiles();
            },
            child: ListView.separated(
              controller: _scrollController,
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: apiProvider.chatProfiles.length,
              separatorBuilder: (context, index) => Divider(
                height: 1,
                indent: 82,
                endIndent: 20,
                color: Colors.grey.shade200,
              ),
              itemBuilder: (context, index) {
                final profile = apiProvider.chatProfiles[index];
                // Generate a consistent color based on the profile name
                final avatarColor = _generateAvatarColor(profile.name);

                // Format the time to be more readable
                final String formattedTime = _formatTimeString(profile.latestMessageTime);

                // Extract message preview
                final String lastMessage = _getLastMessagePreview(profile.latestMessageTime);

                return _buildChatTile(
                  context: context,
                  name: profile.name,
                  lastMessage: lastMessage,
                  time: formattedTime,
                  avatarColor: avatarColor,
                  onTap: () {
                    Get.to(
                          () => ChatScreen(
                        senderId: userId,
                        receiverId:profile.id.toString(),
                        receiverName: profile.name,
                      ),
                      transition: Transition.rightToLeft,
                      duration: const Duration(milliseconds: 300),
                    );
                  },
                  hasUnread: index % 3 == 0, // Mock unread messages for demo
                );
              },
            ),
          );
        },
      ),
    );
  }

  // Helper method to generate a consistent color based on name
  Color _generateAvatarColor(String name) {
    final List<Color> colors = [
      Colors.deepPurple,
      Colors.indigo,
      Colors.blue,
      Colors.teal,
      Colors.green,
      Colors.amber,
      Colors.orange,
      Colors.pink,
    ];

    int hash = name.codeUnits.fold(0, (prev, element) => prev + element);
    return colors[hash % colors.length];
  }

  // Helper method to format time string
  String _formatTimeString(String timeString) {
    try {
      // Assuming timeString is in a format like "2023-06-15 14:30:00"
      final parts = timeString.split(' ');
      if (parts.length >= 2) {
        final timePart = parts[1];
        final hourMinute = timePart.substring(0, 5); // Extract "14:30"
        return hourMinute;
      }
      return timeString;
    } catch (e) {
      return timeString;
    }
  }

  // Helper method to extract message preview
  String _getLastMessagePreview(String timeString) {
    // In a real app, you would get the actual message
    // This is just a placeholder
    return 'Tap to view conversation history';
  }

  Widget _buildChatTile({
    required BuildContext context,
    required String name,
    required String lastMessage,
    required String time,
    required Color avatarColor,
    required VoidCallback onTap,
    bool hasUnread = false,
  }) {
    return Card(
      color: Colors.cyan.shade100,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      elevation: 0.5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: ListTile(
            leading: Stack(
              children: [
                Hero(
                  tag: 'avatar_$name',
                  child: CircleAvatar(
                    radius: 28,
                    backgroundColor: avatarColor.withOpacity(0.2),
                    child: Text(
                      name[0].toUpperCase(),
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: avatarColor,
                      ),
                    ),
                  ),
                ),
                if (hasUnread)
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      width: 14,
                      height: 14,
                      decoration: BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
              ],
            ),
            title: Text(
              name,
              style: TextStyle(
                fontWeight: hasUnread ? FontWeight.bold : FontWeight.w600,
                fontSize: 17,
              ),
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                lastMessage,
                style: TextStyle(
                  color: hasUnread ? Colors.black87 : Colors.grey.shade600,
                  fontWeight: hasUnread ? FontWeight.w500 : FontWeight.normal,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  time,
                  style: TextStyle(
                    fontSize: 12,
                    color: hasUnread ? Colors.cyan.shade700 : Colors.grey.shade500,
                    fontWeight: hasUnread ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
                const SizedBox(height: 4),
                if (hasUnread)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.cyan.shade600,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Text(
                      'New',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ChatProfile {
  final int id;
  final String name;
  final String? userImage;
  final String latestMessageTime;

  ChatProfile({required this.id, required this.name, this.userImage, required this.latestMessageTime});

  factory ChatProfile.fromJson(Map<String, dynamic> json) {
    return ChatProfile(
      id: json['id'],
      name: json['name'],
      userImage: json['user_image'],
      latestMessageTime: json['latest_message_time'],
    );
  }
}