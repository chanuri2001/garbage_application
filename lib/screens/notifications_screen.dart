import 'package:flutter/material.dart';
import 'package:garbage_application/models/NotificationItem.dart';


class NotificationsScreen extends StatelessWidget {
  NotificationsScreen({Key? key}) : super(key: key);

  final List<NotificationItem> notifications = [
    NotificationItem(
      icon: Icons.delete,
      color: Colors.green,
      title: 'Garbage Collection Alert',
      subtitle: 'General waste collection vehicle is approaching your area. Expected in 15 mins.',
      timeAgo: '2h ago',
      category: 'Garbage',
      date: DateTime.now(),
    ),
    NotificationItem(
      icon: Icons.water_damage,
      color: Colors.blue,
      title: 'Water Supply Interruption',
      subtitle: 'Water supply will be interrupted today from 2:00 PM to 6:00 PM due to maintenance.',
      timeAgo: '4h ago',
      category: 'Services',
      date: DateTime.now(),
    ),
    NotificationItem(
      icon: Icons.construction,
      color: Colors.orange,
      title: 'Road Maintenance Notice',
      subtitle: 'Main Street will be closed from Apr 16-18 for repairs. Please use alternate routes.',
      category: 'Services',
      date: DateTime.now().subtract(const Duration(days: 1)),
    ),
    NotificationItem(
      icon: Icons.people,
      color: Colors.purple,
      title: 'Community Meeting',
      subtitle: 'Town Hall meeting on Apr 20, 6:00 PM at Community Center to discuss local initiatives.',
      category: 'News',
      date: DateTime.now().subtract(const Duration(days: 1)),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        centerTitle: true,
        backgroundColor: Colors.blue[900],
        foregroundColor: Colors.white,
        actions: [
          TextButton(
            onPressed: () {
              // Clear all notifications logic
            },
            child: const Text('Clear All', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
      body: DefaultTabController(
        length: 4,
        child: Column(
          children: [
            Container(
              color: Colors.blue[900],
              child: const TabBar(
                isScrollable: true,
                labelColor: Colors.white,
                unselectedLabelColor: Colors.white70,
                indicatorColor: Colors.white,
                tabs: [
                  Tab(text: 'All'),
                  Tab(text: 'Garbage'),
                  Tab(text: 'Services'),
                  Tab(text: 'News'),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _buildNotificationsList(notifications),
                  _buildNotificationsList(
                    notifications.where((n) => n.category == 'Garbage').toList(),
                  ),
                  _buildNotificationsList(
                    notifications.where((n) => n.category == 'Services').toList(),
                  ),
                  _buildNotificationsList(
                    notifications.where((n) => n.category == 'News').toList(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacementNamed(context, '/home');
          } else if (index == 2) {
            Navigator.pushNamed(context, '/garbageMap');
          } else if (index == 3) {
            Navigator.pushNamed(context, '/profile');
          }
        },
        selectedItemColor: Colors.blue[900],
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.notifications), label: 'Alerts'),
          BottomNavigationBarItem(icon: Icon(Icons.map), label: 'Map'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  static Widget _buildNotificationsList(List<NotificationItem> items) {
    if (items.isEmpty) {
      return _buildEmptyState('No notifications yet.');
    }

    List<NotificationItem> today = items.where((n) => isToday(n.date)).toList();
    List<NotificationItem> yesterday = items.where((n) => isYesterday(n.date)).toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (today.isNotEmpty) ...[
          _buildSectionHeader('Today'),
          ...today.map(_buildNotificationCard).toList(),
        ],
        if (yesterday.isNotEmpty) ...[
          const SizedBox(height: 16),
          _buildSectionHeader('Yesterday'),
          ...yesterday.map(_buildNotificationCard).toList(),
        ],
      ],
    );
  }

  static Widget _buildNotificationCard(NotificationItem item) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: item.color.withOpacity(0.2),
          child: Icon(item.icon, color: item.color),
        ),
        title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4.0),
          child: Text(item.subtitle),
        ),
        trailing: item.timeAgo != null
            ? Text(
                item.timeAgo!,
                style: TextStyle(color: Colors.grey[600], fontSize: 12),
              )
            : null,
      ),
    );
  }

  static Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(
        title,
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
    );
  }

  static Widget _buildEmptyState(String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.notifications_off, size: 60, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey[600], fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }

  static bool isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year && date.month == now.month && date.day == now.day;
  }

  static bool isYesterday(DateTime date) {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return date.year == yesterday.year && date.month == yesterday.month && date.day == yesterday.day;
  }
}
