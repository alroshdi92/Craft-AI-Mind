import 'package:flutter/material.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = [
      _NotificationItem(
        title: 'Your Order Will Be Ship. Once We Get Confirm Address',
        time: '16 minute ago',
        imageColor: const Color(0xFF90A4AE),
      ),
      _NotificationItem(
        title: 'Special Offer On Bean Upto 48% Off All The Products',
        time: '26 minute ago',
        imageColor: const Color(0xFFFBC02D),
      ),
      _NotificationItem(
        title: 'New Products You May Like Are Available Go And Show Now.',
        time: '49 minute ago',
        imageColor: const Color(0xFF81C784),
      ),
      _NotificationItem(
        title: 'Your Order 3 Summery Green Cihar Has Been Shipped!',
        time: '16 days ago',
        imageColor: const Color(0xFFB0BEC5),
        isLocked: true,
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF6F7F9),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 18),
          ),
        ),
        centerTitle: true,
        title: const Text(
          'Notifications',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Colors.black),
        ),
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text('Clear All', style: TextStyle(color: Colors.grey)),
          ),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemBuilder: (context, index) {
          final item = notifications[index];
          return Dismissible(
            key: ValueKey('n$index'),
            direction: DismissDirection.endToStart,
            background: Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.symmetric(horizontal: 24),
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(Icons.delete_outline, color: Colors.red),
            ),
            child: _NotificationTile(item: item),
          );
        },
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemCount: notifications.length,
      ),
    );
  }
}

class _NotificationItem {
  final String title;
  final String time;
  final Color imageColor;
  final bool isLocked;
  const _NotificationItem({
    required this.title,
    required this.time,
    required this.imageColor,
    this.isLocked = false,
  });
}

class _NotificationTile extends StatelessWidget {
  final _NotificationItem item;
  const _NotificationTile({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        leading: CircleAvatar(
          radius: 24,
          backgroundColor: item.imageColor.withOpacity(0.15),
          child: Icon(
            item.isLocked ? Icons.lock_outline : Icons.chair_alt,
            color: item.imageColor,
          ),
        ),
        title: Text(
          item.title,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          item.time,
          style: const TextStyle(color: Colors.grey, fontSize: 12),
        ),
      ),
    );
  }
}


