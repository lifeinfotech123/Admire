import 'package:flutter/material.dart';
import 'package:olx_india/view/dashboard/chat_screen.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChatListScreen extends StatelessWidget {
  const ChatListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.grey[50],
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: const Text(
            'Messages',
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 28,
              color: Color(0xFF1E1E1E),
              letterSpacing: -0.5,
            ),
          ),
          elevation: 0,
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(80),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(30),
              ),
              child: TabBar(
                padding: const EdgeInsets.all(5),
                indicator: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                labelColor: const Color(0xFF246BFD),
                unselectedLabelColor: Colors.grey[600],
                labelStyle: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
                unselectedLabelStyle: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 15,
                  color: Colors.grey[600],
                ),
                tabs: [
                  _buildTab(Icons.all_inbox, 'All'),
                  _buildTab(Icons.shopping_cart, 'Buying'),
                  _buildTab(Icons.store, 'Selling'),
                ],
              ),
            ),
          ),
        ),
        body: TabBarView(
          children: [
            _buildChatList(10, isAll: true),
            _buildChatList(5, isBuying: true),
            _buildChatList(5, isSelling: true),
          ],
        ),
      ),
    );
  }

  Widget _buildTab(IconData icon, String text) {
    return Tab(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 20),
            const SizedBox(width: 8),
            Flexible( // Added Flexible to prevent overflow
              child: Text(
                text,

              ),
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildChatList(int itemCount, {bool isAll = false, bool isBuying = false, bool isSelling = false}) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 12),
      itemCount: itemCount,
      itemBuilder: (context, index) {
        return _buildChatTile(
          name: isAll ? 'User ${index + 1}' : (isBuying ? 'Seller ${index + 1}' : 'Buyer ${index + 1}'),
          lastMessage: _getLastMessage(isAll, isBuying, isSelling, index),
          time: _getTime(index),
          unreadCount: index % 3,
          isBuying: isBuying,
          isSelling: isSelling,
          avatarColor: _getAvatarColor(index),
        );
      },
    );
  }

  String _getLastMessage(bool isAll, bool isBuying, bool isSelling, int index) {
    if (isBuying) return 'Hey! Is the item still available?';
    if (isSelling) return 'I\'m interested in your product...';
    return 'Last message from conversation ${index + 1}';
  }

  String _getTime(int index) {
    final hour = (index % 12) + 1;
    final minute = (index * 7) % 60;
    return '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')} ${hour >= 12 ? 'PM' : 'AM'}';
  }

  Color _getAvatarColor(int index) {
    final colors = [
      const Color(0xFF246BFD),
      const Color(0xFF4CAF50),
      const Color(0xFFFFA726),
      const Color(0xFFE91E63),
      const Color(0xFF9C27B0),
    ];
    return colors[index % colors.length];
  }

  Widget _buildChatTile({
    required String name,
    required String lastMessage,
    required String time,
    required Color avatarColor,
    int unreadCount = 0,
    bool isBuying = false,
    bool isSelling = false,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        onTap: () => Get.to(() => const ChatScreen()),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        leading: CircleAvatar(
          radius: 28,
          backgroundColor: avatarColor.withOpacity(0.2),
          child: Text(
            name[0],
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: avatarColor,
            ),
          ),
        ),
        title: Row(
          children: [
            Expanded(
              child: Text(
                name,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                  color: Color(0xFF1E1E1E),
                ),
              ),
            ),
            if (isBuying || isSelling)
              _buildStatusBadge(isBuying),
          ],
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Text(
            lastMessage,
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 14,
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
                color: Colors.grey[600],
                fontSize: 12,
              ),
            ),
            if (unreadCount > 0) ...[
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: const Color(0xFF246BFD),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  unreadCount.toString(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildStatusBadge(bool isBuying) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      margin: const EdgeInsets.only(left: 8),
      decoration: BoxDecoration(
        color: isBuying ? const Color(0xFFE3F2FD) : const Color(0xFFE8F5E9),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        isBuying ? 'Buying' : 'Selling',
        style: TextStyle(
          color: isBuying ? const Color(0xFF246BFD) : const Color(0xFF4CAF50),
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}