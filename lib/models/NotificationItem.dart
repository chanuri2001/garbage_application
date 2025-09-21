// models/notification_item.dart

import 'package:flutter/material.dart';

class NotificationItem {
  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final String? timeAgo;
  final String category; // Garbage, Services, News, etc.
  final DateTime date; // Used to separate Today / Yesterday

  NotificationItem({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
    this.timeAgo,
    required this.category,
    required this.date,
  });
}
