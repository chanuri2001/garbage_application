import 'package:flutter/material.dart';

class ReportHistoryScreen extends StatefulWidget {
  @override
  _ReportHistoryScreenState createState() => _ReportHistoryScreenState();
}

class _ReportHistoryScreenState extends State<ReportHistoryScreen>
    with SingleTickerProviderStateMixin {
  String _selectedFilter = 'All';
  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController();
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _tabController.addListener(() {
      if (_tabController.indexIsChanging) {
        setState(() {
          switch (_tabController.index) {
            case 0:
              _selectedFilter = 'All';
              break;
            case 1:
              _selectedFilter = 'Pending';
              break;
            case 2:
              _selectedFilter = 'In Progress';
              break;
            case 3:
              _selectedFilter = 'Resolved';
              break;
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  final List<Map<String, dynamic>> allReports = [
    {
      'id': '2025-0421',
      'title': 'Missed Garbage Collection',
      'description':
          'Garbage collection vehicle did not pick up waste bins as scheduled',
      'ref': '#REP-2025-0421',
      'date': 'Apr 10, 2025',
      'timestamp': DateTime(2025, 4, 10),
      'status': 'Pending',
      'category': 'Garbage Collection',
      'location': '123 Main Street, Colombo 05',
      'hasPhotos': true,
      'updates': [
        {
          'date': 'Apr 10, 2025',
          'message': 'Report submitted',
          'status': 'Pending',
        },
      ],
    },
    {
      'id': '2025-0418',
      'title': 'Street Light Not Working',
      'description':
          'Street light at the corner of Main St. and Park Ave. is not functioning',
      'ref': '#REP-2025-0418',
      'date': 'Apr 5, 2025',
      'timestamp': DateTime(2025, 4, 5),
      'status': 'In Progress',
      'category': 'Electricity',
      'location': 'Corner of Main St. and Park Ave., Colombo 03',
      'hasPhotos': true,
      'updates': [
        {
          'date': 'Apr 5, 2025',
          'message': 'Report submitted',
          'status': 'Pending',
        },
        {
          'date': 'Apr 7, 2025',
          'message': 'Assigned to maintenance team',
          'status': 'In Progress',
        },
      ],
    },
    {
      'id': '2025-0420',
      'title': 'Water Leak',
      'description':
          'Water leaking from main pipe on Central Road near house #45',
      'ref': '#REP-2025-0420',
      'date': 'Apr 9, 2025',
      'timestamp': DateTime(2025, 4, 9),
      'status': 'Resolved',
      'category': 'Water Supply',
      'location': 'Central Road, near house #45, Colombo 07',
      'hasPhotos': false,
      'updates': [
        {
          'date': 'Apr 9, 2025',
          'message': 'Report submitted',
          'status': 'Pending',
        },
        {
          'date': 'Apr 10, 2025',
          'message': 'Assigned to water department',
          'status': 'In Progress',
        },
        {
          'date': 'Apr 12, 2025',
          'message': 'Leak fixed and tested',
          'status': 'Resolved',
        },
      ],
    },
    {
      'id': '2025-0417',
      'title': 'Neighbor Noise Complaint',
      'description': 'Excessive noise from apartment #302 at night time',
      'ref': '#REP-2025-0417',
      'date': 'Apr 3, 2025',
      'timestamp': DateTime(2025, 4, 3),
      'status': 'Resolved',
      'category': 'Noise Complaint',
      'location': 'Apartment Building B, Colombo 04',
      'hasPhotos': false,
      'updates': [
        {
          'date': 'Apr 3, 2025',
          'message': 'Report submitted',
          'status': 'Pending',
        },
        {
          'date': 'Apr 4, 2025',
          'message': 'Assigned to community officer',
          'status': 'In Progress',
        },
        {
          'date': 'Apr 6, 2025',
          'message': 'Warning issued to resident',
          'status': 'In Progress',
        },
        {
          'date': 'Apr 8, 2025',
          'message': 'Follow-up completed, no further noise reported',
          'status': 'Resolved',
        },
      ],
    },
  ];

  List<Map<String, dynamic>> get filteredReports {
    List<Map<String, dynamic>> reports = List.from(allReports);

    // Apply status filter
    if (_selectedFilter != 'All') {
      reports =
          reports
              .where((report) => report['status'] == _selectedFilter)
              .toList();
    }

    // Apply search filter if searching
    if (_isSearching && _searchController.text.isNotEmpty) {
      final query = _searchController.text.toLowerCase();
      reports =
          reports.where((report) {
            return report['title'].toLowerCase().contains(query) ||
                report['description'].toLowerCase().contains(query) ||
                report['ref'].toLowerCase().contains(query) ||
                report['category'].toLowerCase().contains(query);
          }).toList();
    }

    // Sort by date (newest first)
    reports.sort((a, b) => b['timestamp'].compareTo(a['timestamp']));

    return reports;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            _isSearching
                ? TextField(
                  controller: _searchController,
                  autofocus: true,
                  decoration: InputDecoration(
                    hintText: 'Search reports...',
                    hintStyle: TextStyle(color: Colors.white70),
                    border: InputBorder.none,
                  ),
                  style: TextStyle(color: Colors.white),
                  onChanged: (value) {
                    setState(() {});
                  },
                )
                : Text('My Reports'),
        centerTitle: !_isSearching,
        foregroundColor: Colors.white,
        backgroundColor: Colors.blue[900],
        actions: [
          IconButton(
            icon: Icon(_isSearching ? Icons.close : Icons.search),
            onPressed: () {
              setState(() {
                _isSearching = !_isSearching;
                if (!_isSearching) {
                  _searchController.clear();
                }
              });
            },
          ),
          IconButton(
            icon: Icon(Icons.filter_list),
            onPressed: _showSortFilterOptions,
          ),
        ],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(48),
          child: TabBar(
            controller: _tabController,
            isScrollable: true,
            indicatorColor: Colors.white,
            tabs: [
              Tab(text: 'All (${allReports.length})'),
              Tab(
                text:
                    'Pending (${allReports.where((r) => r['status'] == 'Pending').length})',
              ),
              Tab(
                text:
                    'In Progress (${allReports.where((r) => r['status'] == 'In Progress').length})',
              ),
              Tab(
                text:
                    'Resolved (${allReports.where((r) => r['status'] == 'Resolved').length})',
              ),
            ],
          ),
        ),
      ),
      body:
          filteredReports.isEmpty
              ? _buildEmptyState()
              : RefreshIndicator(
                onRefresh: _refreshReports,
                color: Colors.blue[900],
                child: ListView.builder(
                  padding: EdgeInsets.all(16),
                  itemCount: filteredReports.length + 1, // +1 for the header
                  itemBuilder: (context, index) {
                    if (index == 0) {
                      return _buildHeader();
                    }
                    final report = filteredReports[index - 1];
                    return _buildReportCard(report);
                  },
                ),
              ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, '/report-issue');
        },
        backgroundColor: Colors.blue[900],
        child: Icon(Icons.add, color: Colors.white),
        tooltip: 'New Report',
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2, // Reports tab is selected
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacementNamed(context, '/home');
          } else if (index == 1) {
            Navigator.pushNamed(context, '/notifications');
          } else if (index == 3) {
            Navigator.pushNamed(context, '/profile');
          }
        },
        selectedItemColor: Colors.blue[900],
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Alerts',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.assignment),
            label: 'Reports',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.assignment_outlined, size: 80, color: Colors.grey[400]),
          SizedBox(height: 16),
          Text(
            _isSearching
                ? 'No reports match your search'
                : 'No ${_selectedFilter != 'All' ? _selectedFilter.toLowerCase() : ''} reports yet',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.grey[700],
            ),
          ),
          SizedBox(height: 8),
          Text(
            _isSearching
                ? 'Try a different search term'
                : 'Your submitted reports will appear here',
            style: TextStyle(color: Colors.grey[600]),
          ),
          SizedBox(height: 24),
          if (!_isSearching)
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pushNamed(context, '/report-issue');
              },
              icon: Icon(Icons.add),
              label: Text('SUBMIT NEW REPORT'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue[900],
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Your Reports (${filteredReports.length})',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.blue[900],
            ),
          ),
          if (_isSearching && _searchController.text.isNotEmpty)
            Text(
              'Search results',
              style: TextStyle(
                color: Colors.grey[600],
                fontStyle: FontStyle.italic,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildReportCard(Map<String, dynamic> report) {
    Color statusColor;
    IconData statusIcon;

    switch (report['status']) {
      case 'Pending':
        statusColor = Colors.orange;
        statusIcon = Icons.hourglass_empty;
        break;
      case 'In Progress':
        statusColor = Colors.blue;
        statusIcon = Icons.engineering;
        break;
      case 'Resolved':
        statusColor = Colors.green;
        statusIcon = Icons.check_circle;
        break;
      default:
        statusColor = Colors.grey;
        statusIcon = Icons.info;
    }

    return Card(
      margin: EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () => _showReportDetails(report),
        borderRadius: BorderRadius.circular(12),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: _getCategoryColor(
                            report['category'],
                          ).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          _getCategoryIcon(report['category']),
                          color: _getCategoryColor(report['category']),
                          size: 20,
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              report['title'],
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            SizedBox(height: 2),
                            Text(
                              report['category'],
                              style: TextStyle(
                                color: Colors.grey[600],
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: statusColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: statusColor.withOpacity(0.3),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(statusIcon, size: 12, color: statusColor),
                            SizedBox(width: 4),
                            Text(
                              report['status'],
                              style: TextStyle(
                                color: statusColor,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                  Text(
                    report['description'],
                    style: TextStyle(fontSize: 14),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        size: 14,
                        color: Colors.grey[600],
                      ),
                      SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          report['location'],
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 12,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Divider(height: 1),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.tag, size: 14, color: Colors.grey[600]),
                      SizedBox(width: 4),
                      Text(
                        report['ref'],
                        style: TextStyle(color: Colors.grey[600], fontSize: 12),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Icon(
                        Icons.calendar_today,
                        size: 14,
                        color: Colors.grey[600],
                      ),
                      SizedBox(width: 4),
                      Text(
                        report['date'],
                        style: TextStyle(color: Colors.grey[600], fontSize: 12),
                      ),
                    ],
                  ),
                  if (report['hasPhotos'])
                    Row(
                      children: [
                        Icon(Icons.photo, size: 14, color: Colors.grey[600]),
                        SizedBox(width: 4),
                        Text(
                          'Photos',
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(12),
                  bottomRight: Radius.circular(12),
                ),
              ),
              child: Center(
                child: Text(
                  'TAP TO VIEW DETAILS',
                  style: TextStyle(
                    color: Colors.blue[900],
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'Garbage Collection':
        return Colors.green[700]!;
      case 'Water Supply':
        return Colors.blue[700]!;
      case 'Electricity':
        return Colors.amber[700]!;
      case 'Road Maintenance':
        return Colors.brown[700]!;
      case 'Noise Complaint':
        return Colors.purple[700]!;
      default:
        return Colors.grey[700]!;
    }
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Garbage Collection':
        return Icons.delete;
      case 'Water Supply':
        return Icons.water_drop;
      case 'Electricity':
        return Icons.electric_bolt;
      case 'Road Maintenance':
        return Icons.construction;
      case 'Noise Complaint':
        return Icons.volume_up;
      default:
        return Icons.category;
    }
  }

  void _showReportDetails(Map<String, dynamic> report) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder:
          (context) => DraggableScrollableSheet(
            initialChildSize: 0.9,
            minChildSize: 0.5,
            maxChildSize: 0.95,
            expand: false,
            builder: (context, scrollController) {
              return Container(
                padding: EdgeInsets.only(top: 8),
                child: Column(
                  children: [
                    // Drag handle
                    Container(
                      width: 40,
                      height: 4,
                      margin: EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),

                    // Header
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Report Details',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.blue[900],
                              ),
                            ),
                          ),
                          IconButton(
                            icon: Icon(Icons.close),
                            onPressed: () => Navigator.pop(context),
                          ),
                        ],
                      ),
                    ),

                    Divider(),

                    // Content
                    Expanded(
                      child: ListView(
                        controller: scrollController,
                        padding: EdgeInsets.all(20),
                        children: [
                          // Status and Reference
                          Row(
                            children: [
                              _buildStatusBadge(report['status']),
                              SizedBox(width: 12),
                              Text(
                                report['ref'],
                                style: TextStyle(
                                  color: Colors.grey[700],
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 20),

                          // Title and Category
                          Text(
                            report['title'],
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 8),
                          Row(
                            children: [
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: _getCategoryColor(
                                    report['category'],
                                  ).withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      _getCategoryIcon(report['category']),
                                      size: 14,
                                      color: _getCategoryColor(
                                        report['category'],
                                      ),
                                    ),
                                    SizedBox(width: 4),
                                    Text(
                                      report['category'],
                                      style: TextStyle(
                                        color: _getCategoryColor(
                                          report['category'],
                                        ),
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 8),
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.grey[200],
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.calendar_today,
                                      size: 14,
                                      color: Colors.grey[700],
                                    ),
                                    SizedBox(width: 4),
                                    Text(
                                      report['date'],
                                      style: TextStyle(
                                        color: Colors.grey[700],
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 24),

                          // Description
                          _buildDetailSection(
                            'Description',
                            Icons.description,
                            [Text(report['description'])],
                          ),

                          // Location
                          _buildDetailSection('Location', Icons.location_on, [
                            Text(report['location']),
                            SizedBox(height: 8),
                            Container(
                              height: 120,
                              decoration: BoxDecoration(
                                color: Colors.grey[200],
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Center(
                                child: Icon(
                                  Icons.map,
                                  size: 40,
                                  color: Colors.grey[400],
                                ),
                              ),
                            ),
                          ]),

                          // Photos
                          if (report['hasPhotos'])
                            _buildDetailSection('Photos', Icons.photo_library, [
                              SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  children: List.generate(
                                    3, // Assuming 3 photos
                                    (index) => Container(
                                      width: 120,
                                      height: 120,
                                      margin: EdgeInsets.only(right: 8),
                                      decoration: BoxDecoration(
                                        color: Colors.grey[300],
                                        borderRadius: BorderRadius.circular(8),
                                        image: DecorationImage(
                                          image: NetworkImage(
                                            'https://picsum.photos/200/300?random=$index',
                                          ),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ]),

                          // Progress Timeline
                          _buildDetailSection(
                            'Progress Updates',
                            Icons.history,
                            [
                              Column(
                                children: List.generate(
                                  report['updates'].length,
                                  (index) => _buildTimelineItem(
                                    report['updates'][index],
                                    isLast:
                                        index == report['updates'].length - 1,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 32),

                          // Action Buttons
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton.icon(
                                  icon: Icon(Icons.share),
                                  label: Text('SHARE'),
                                  onPressed: () {},
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: Colors.blue[900],
                                    side: BorderSide(color: Colors.blue[900]!),
                                    padding: EdgeInsets.symmetric(vertical: 12),
                                  ),
                                ),
                              ),
                              SizedBox(width: 12),
                              Expanded(
                                child: ElevatedButton.icon(
                                  icon: Icon(Icons.message),
                                  label: Text('FOLLOW UP'),
                                  onPressed: () {},
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.blue[900],
                                    foregroundColor: Colors.white,
                                    padding: EdgeInsets.symmetric(vertical: 12),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
    );
  }

  Widget _buildStatusBadge(String status) {
    Color color;
    IconData icon;

    switch (status) {
      case 'Pending':
        color = Colors.orange;
        icon = Icons.hourglass_empty;
        break;
      case 'In Progress':
        color = Colors.blue;
        icon = Icons.engineering;
        break;
      case 'Resolved':
        color = Colors.green;
        icon = Icons.check_circle;
        break;
      default:
        color = Colors.grey;
        icon = Icons.info;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          SizedBox(width: 6),
          Text(
            status,
            style: TextStyle(color: color, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailSection(
    String title,
    IconData icon,
    List<Widget> children,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: Colors.blue[900]),
              SizedBox(width: 8),
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[900],
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          ...children,
        ],
      ),
    );
  }

  Widget _buildTimelineItem(
    Map<String, dynamic> update, {
    bool isLast = false,
  }) {
    Color statusColor;

    switch (update['status']) {
      case 'Pending':
        statusColor = Colors.orange;
        break;
      case 'In Progress':
        statusColor = Colors.blue;
        break;
      case 'Resolved':
        statusColor = Colors.green;
        break;
      default:
        statusColor = Colors.grey;
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                color: statusColor,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
            ),
            if (!isLast)
              Container(width: 2, height: 40, color: Colors.grey[300]),
          ],
        ),
        SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                update['date'],
                style: TextStyle(color: Colors.grey[600], fontSize: 12),
              ),
              SizedBox(height: 4),
              Text(
                update['message'],
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
              SizedBox(height: 16),
            ],
          ),
        ),
      ],
    );
  }

  void _showSortFilterOptions() {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder:
          (context) => Container(
            padding: EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Sort & Filter',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue[900],
                  ),
                ),
                SizedBox(height: 20),

                // Sort options
                Text(
                  'Sort by',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[700],
                  ),
                ),
                SizedBox(height: 8),
                _buildSortOption('Newest first', true),
                _buildSortOption('Oldest first', false),
                _buildSortOption('Status (urgent first)', false),

                SizedBox(height: 16),
                Divider(),
                SizedBox(height: 16),

                // Filter options
                Text(
                  'Filter by category',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[700],
                  ),
                ),
                SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _buildFilterChip('All', true),
                    _buildFilterChip('Garbage Collection', false),
                    _buildFilterChip('Water Supply', false),
                    _buildFilterChip('Electricity', false),
                    _buildFilterChip('Road Maintenance', false),
                    _buildFilterChip('Noise Complaint', false),
                  ],
                ),

                SizedBox(height: 24),

                // Apply button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue[900],
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text('APPLY'),
                  ),
                ),
              ],
            ),
          ),
    );
  }

  Widget _buildSortOption(String label, bool isSelected) {
    return InkWell(
      onTap: () {
        // Apply sort option
        Navigator.pop(context);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          children: [
            Icon(
              isSelected
                  ? Icons.radio_button_checked
                  : Icons.radio_button_unchecked,
              color: isSelected ? Colors.blue[900] : Colors.grey[600],
              size: 20,
            ),
            SizedBox(width: 12),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.blue[900] : Colors.black87,
                fontWeight: isSelected ? FontWeight.w500 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label, bool isSelected) {
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {
        // Apply filter
      },
      backgroundColor: Colors.grey[100],
      selectedColor: Colors.blue[100],
      checkmarkColor: Colors.blue[900],
      labelStyle: TextStyle(
        color: isSelected ? Colors.blue[900] : Colors.black87,
      ),
    );
  }

  Future<void> _refreshReports() async {
    // Simulate network request
    await Future.delayed(Duration(seconds: 1));
    setState(() {
      // Refresh data
    });
  }
}
