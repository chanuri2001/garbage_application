import 'package:flutter/material.dart';

class ServiceAnnouncementsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Service Announcements'),
          centerTitle: true,
          backgroundColor: Colors.blue[900],
          foregroundColor: Colors.white,
          bottom: TabBar(
            isScrollable: true,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            indicatorColor: Colors.white,
            tabs: [
              Tab(text: 'All'),
              Tab(text: 'Water'),
              Tab(text: 'Electricity'),
              Tab(text: 'Roads'),
            ],
          ),
        ),
        body: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(16),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search announcements',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _buildAllAnnouncements(),
                  _buildWaterAnnouncements(),
                  _buildElectricityAnnouncements(),
                  _buildRoadAnnouncements(),
                ],
              ),
            ),
          ],
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: 1, // Alerts tab is selected
          onTap: (index) {
            if (index == 0) {
              Navigator.pushReplacementNamed(context, '/home');
            } else if (index == 2) {
              // Navigate to Schedule screen
            } else if (index == 3) {
              Navigator.pushNamed(context, '/profile');
            }
          },
          selectedItemColor: Colors.blue[900],
          unselectedItemColor: Colors.grey,
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(
              icon: Icon(Icons.announcement),
              label: 'Alerts',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.calendar_today), label: 'Schedule'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ],
        ),
      ),
    );
  }

  Widget _buildAllAnnouncements() {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildAnnouncementCard(
            'Water Supply Interruption',
            'Scheduled 4-hour interruption to water supply in Colombo 05 area on Apr 15 from 10:00 AM to 2:00 PM.',
            'URGENT',
            '2 hours ago',
            'Water Department',
            Colors.red,
          ),
          _buildAnnouncementCard(
            'Road Maintenance',
            'Main Street will be closed from Apr 16-18 for repairs. Please use alternate routes during this period.',
            'NOTICE',
            '5 hours ago',
            'Roads Department',
            Colors.orange,
          ),
          _buildAnnouncementCard(
            'Community Meeting',
            'Town Hall meeting on Apr 20, 6:00 PM at Community Center to discuss local initiatives and upcoming projects.',
            'COMMUNITY',
            'Yesterday',
            'Council Office',
            Colors.green,
          ),
        ],
      ),
    );
  }

  Widget _buildWaterAnnouncements() {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildAnnouncementCard(
            'Water Supply Interruption',
            'Scheduled 4-hour interruption to water supply in Colombo 05 area on Apr 15 from 10:00 AM to 2:00 PM.',
            'URGENT',
            '2 hours ago',
            'Water Department',
            Colors.red,
          ),
        ],
      ),
    );
  }

  Widget _buildElectricityAnnouncements() {
    return Center(child: Text('No electricity announcements currently'));
  }

  Widget _buildRoadAnnouncements() {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildAnnouncementCard(
            'Road Maintenance',
            'Main Street will be closed from Apr 16-18 for repairs. Please use alternate routes during this period.',
            'NOTICE',
            '5 hours ago',
            'Roads Department',
            Colors.orange,
          ),
        ],
      ),
    );
  }

  Widget _buildAnnouncementCard(
    String title,
    String description,
    String type,
    String timePosted,
    String department,
    Color typeColor,
  ) {
    return Card(
      margin: EdgeInsets.all(8),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Text(description),
            SizedBox(height: 12),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: typeColor.withOpacity(0.2),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                type,
                style: TextStyle(
                  color: typeColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 12),
            Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Posted: $timePosted',
                  style: TextStyle(color: Colors.grey),
                ),
                Text(
                  department,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.blue[900],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}