import 'package:flutter/material.dart';
import 'package:garbage_application/models/UserProfile.dart';

class ProfileScreen extends StatefulWidget {
  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late UserProfile userProfile;

  bool collectionReminders = true;
  bool serviceAlerts = true;
  bool communityUpdates = false;
  bool darkMode = false;
  String selectedLanguage = 'English';

  @override
  void initState() {
    super.initState();
    userProfile = UserProfile(
      uid: '001', // You can set real UID from backend later
      name: 'John Smith',
      email: 'john.smith@example.com',
      phone: '+94 71 234 5678',
      address: '123 Main Street, Colombo 05',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Profile Settings'),
        centerTitle: true,
        backgroundColor: Colors.blue[900],
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProfileHeader(),

            SizedBox(height: 20),
            _buildSectionTitle('Personal Information'),
            _buildInfoItem('Email', userProfile.email),
            _buildInfoItem('Phone', userProfile.phone),
            _buildInfoItem('Address', userProfile.address),

            SizedBox(height: 20),
            _buildSectionTitle('Notification Settings'),
            _buildSwitchItem('Collection Reminders', collectionReminders, (
              val,
            ) {
              setState(() => collectionReminders = val);
            }),
            _buildSwitchItem('Service Alerts', serviceAlerts, (val) {
              setState(() => serviceAlerts = val);
            }),
            _buildSwitchItem('Community Updates', communityUpdates, (val) {
              setState(() => communityUpdates = val);
            }),

            SizedBox(height: 20),
            _buildSectionTitle('App Settings'),
            _buildDropdownItem(
              'Language',
              ['English', 'Sinhala', 'Tamil'],
              selectedLanguage,
              (newLang) {
                setState(() => selectedLanguage = newLang);
              },
            ),
            _buildSwitchItem('Dark Mode', darkMode, (val) {
              setState(() => darkMode = val);
            }),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 3,
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacementNamed(context, '/home');
          } else if (index == 1) {
            Navigator.pushNamed(context, '/events');
          } else if (index == 2) {
            Navigator.pushNamed(context, '/garbageMap');
          }
        },
        selectedItemColor: Colors.blue[900],
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.event), label: 'Events'),
          BottomNavigationBarItem(icon: Icon(Icons.map), label: 'Map'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Center(
      child: Column(
        children: [
          Stack(
            alignment: Alignment.bottomRight,
            children: [
              CircleAvatar(
                radius: 45,
                backgroundColor: Colors.blue[900],
                child: Text(
                  _getInitials(userProfile.name),
                  style: TextStyle(
                    fontSize: 28,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              CircleAvatar(
                radius: 14,
                backgroundColor: Colors.white,
                child: Icon(Icons.edit, size: 18, color: Colors.blue[900]),
              ),
            ],
          ),
          SizedBox(height: 8),
          Text(
            userProfile.name,
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 4),
          Text(
            'View and edit your profile',
            style: TextStyle(color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.blue[900],
          ),
        ),
        SizedBox(height: 8),
        Divider(thickness: 1),
        SizedBox(height: 8),
      ],
    );
  }

  Widget _buildInfoItem(String label, String value) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(
        label,
        style: TextStyle(color: Colors.grey[600], fontWeight: FontWeight.bold),
      ),
      subtitle: Text(value),
      trailing: Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      onTap: () {
        // Navigate to edit screen maybe?
      },
    );
  }

  Widget _buildSwitchItem(
    String label,
    bool value,
    ValueChanged<bool> onChanged,
  ) {
    return SwitchListTile(
      title: Text(label),
      value: value,
      activeColor: Colors.blue[900],
      onChanged: onChanged,
      contentPadding: EdgeInsets.zero,
    );
  }

  Widget _buildDropdownItem(
    String label,
    List<String> options,
    String currentValue,
    ValueChanged<String> onChanged,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.grey[600],
            ),
          ),
          SizedBox(height: 4),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: DropdownButton<String>(
              value: currentValue,
              isExpanded: true,
              underline: SizedBox(),
              items:
                  options.map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
              onChanged: (String? newValue) {
                if (newValue != null) {
                  onChanged(newValue);
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  String _getInitials(String name) {
    List<String> names = name.split(' ');
    if (names.length > 1) {
      return names[0][0] + names[1][0];
    } else if (names.isNotEmpty) {
      return names[0][0];
    }
    return '';
  }
}
