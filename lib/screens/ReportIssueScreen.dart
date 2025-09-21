import 'package:flutter/material.dart';
import 'package:garbage_application/models/IssueReport.dart';

class ReportIssueScreen extends StatefulWidget {
  @override
  _ReportIssueScreenState createState() => _ReportIssueScreenState();
}

class _ReportIssueScreenState extends State<ReportIssueScreen> {
  final _formKey = GlobalKey<FormState>();
  String _selectedIssueType = 'Garbage Collection';
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _contactController = TextEditingController(
    text: '+94 71 234 5678',
  );
  String _location = '123 Main Street, Colombo 05';
  List<String> _photos = [];
  bool _isSubmitting = false;
  int _currentStep = 0;
  
  final List<String> _issueTypes = [
    'Garbage Collection',
    'Water Supply',
    'Electricity',
    'Road Maintenance',
    'Public Safety',
    'Noise Complaint',
    'Other',
  ];

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _contactController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Report Issue'),
        centerTitle: true,
        backgroundColor: Colors.blue[900],
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.help_outline),
            onPressed: _showHelpDialog,
            tooltip: 'Help',
          ),
        ],
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: Stepper(
            currentStep: _currentStep,
            onStepContinue: () {
              if (_currentStep < 3) {
                setState(() {
                  _currentStep += 1;
                });
              } else {
                _handleSubmit();
              }
            },
            onStepCancel: () {
              if (_currentStep > 0) {
                setState(() {
                  _currentStep -= 1;
                });
              }
            },
            controlsBuilder: (context, details) {
              return Padding(
                padding: const EdgeInsets.only(top: 20.0),
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: details.onStepContinue,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue[900],
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Text(
                          _currentStep == 3 ? 'SUBMIT REPORT' : 'CONTINUE',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    if (_currentStep > 0) ...[
                      SizedBox(width: 12),
                      OutlinedButton(
                        onPressed: details.onStepCancel,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.blue[900],
                          side: BorderSide(color: Colors.blue[900]!),
                          padding: EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Text('BACK'),
                      ),
                    ],
                  ],
                ),
              );
            },
            steps: [
              // Step 1: Issue Type and Location
              Step(
                title: Text('Issue Details', style: TextStyle(color: Colors.blue[900])),
                subtitle: Text('Type and location of the issue'),
                content: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildInfoCard(),
                    SizedBox(height: 20),
                    
                    // Issue Type
                    _buildSectionHeader('Issue Type*'),
                    SizedBox(height: 8),
                    _buildIssueTypeSelector(),
                    SizedBox(height: 20),
                    
                    // Location
                    _buildSectionHeader('Location*'),
                    SizedBox(height: 8),
                    _buildLocationField(),
                  ],
                ),
                isActive: _currentStep >= 0,
                state: _currentStep > 0 ? StepState.complete : StepState.indexed,
              ),
              
              // Step 2: Title and Description
              Step(
                title: Text('Description', style: TextStyle(color: Colors.blue[900])),
                subtitle: Text('Provide details about the issue'),
                content: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    _buildSectionHeader('Title*'),
                    SizedBox(height: 8),
                    _buildTitleField(),
                    SizedBox(height: 20),
                    
                    // Description
                    _buildSectionHeader('Description*'),
                    SizedBox(height: 8),
                    _buildDescriptionField(),
                  ],
                ),
                isActive: _currentStep >= 1,
                state: _currentStep > 1 ? StepState.complete : StepState.indexed,
              ),
              
              // Step 3: Photos
              Step(
                title: Text('Photos', style: TextStyle(color: Colors.blue[900])),
                subtitle: Text('Add photos of the issue (optional)'),
                content: _buildPhotoSection(),
                isActive: _currentStep >= 2,
                state: _currentStep > 2 ? StepState.complete : StepState.indexed,
              ),
              
              // Step 4: Contact and Review
              Step(
                title: Text('Review & Submit', style: TextStyle(color: Colors.blue[900])),
                subtitle: Text('Review your report and submit'),
                content: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Contact Info
                    _buildSectionHeader('Contact Number*'),
                    SizedBox(height: 8),
                    _buildContactField(),
                    SizedBox(height: 24),
                    
                    // Review Summary
                    _buildReviewSummary(),
                    SizedBox(height: 12),
                    
                    if (_isSubmitting)
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(Colors.blue[900]!),
                          ),
                        ),
                      ),
                  ],
                ),
                isActive: _currentStep >= 3,
                state: _currentStep > 3 ? StepState.complete : StepState.indexed,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper Widget Methods
  Widget _buildInfoCard() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blue[100]!),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline, color: Colors.blue[900], size: 24),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'How to report an issue effectively:',
                  style: TextStyle(
                    color: Colors.blue[900],
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  '• Be specific about the location\n• Provide clear details\n• Add photos if possible',
                  style: TextStyle(color: Colors.blue[800], fontSize: 14),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: Colors.blue[900],
      ),
    );
  }

  Widget _buildIssueTypeSelector() {
    return Column(
      children: [
        Container(
          height: 50,
          decoration: _inputDecoration(),
          child: DropdownButtonFormField<String>(
            value: _selectedIssueType,
            decoration: InputDecoration(
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(horizontal: 16),
              prefixIcon: Icon(Icons.category, color: Colors.blue[900]),
            ),
            items: _issueTypes.map((String value) {
              return DropdownMenuItem<String>(value: value, child: Text(value));
            }).toList(),
            onChanged: (value) {
              if (value != null) {
                setState(() => _selectedIssueType = value);
              }
            },
            validator: (value) => value == null ? 'Please select an issue type' : null,
          ),
        ),
        SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: _issueTypes.map((type) => _buildIssueTypeChip(type)).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildIssueTypeChip(String type) {
    final isSelected = _selectedIssueType == type;
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: ChoiceChip(
        label: Text(type),
        selected: isSelected,
        onSelected: (selected) {
          if (selected) {
            setState(() => _selectedIssueType = type);
          }
        },
        backgroundColor: Colors.grey[100],
        selectedColor: Colors.blue[100],
        labelStyle: TextStyle(
          color: isSelected ? Colors.blue[900] : Colors.black87,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }

  Widget _buildLocationField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: _showLocationPicker,
          child: Container(
            padding: EdgeInsets.all(16),
            decoration: _inputDecoration(),
            child: Row(
              children: [
                Icon(Icons.location_on, color: Colors.blue[900]),
                SizedBox(width: 12),
                Expanded(child: Text(_location, style: TextStyle(fontSize: 15))),
                Container(
                  padding: EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.blue[50],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(Icons.edit_location_alt, size: 18, color: Colors.blue[900]),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 8),
        Row(
          children: [
            TextButton.icon(
              icon: Icon(Icons.my_location, size: 16),
              label: Text('Use current location'),
              onPressed: () {
                setState(() => _location = 'Current Location (detected)');
              },
              style: TextButton.styleFrom(
                foregroundColor: Colors.blue[900],
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                visualDensity: VisualDensity.compact,
              ),
            ),
            SizedBox(width: 8),
            TextButton.icon(
              icon: Icon(Icons.map, size: 16),
              label: Text('Open map'),
              onPressed: _showLocationPicker,
              style: TextButton.styleFrom(
                foregroundColor: Colors.blue[900],
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                visualDensity: VisualDensity.compact,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTitleField() {
    return TextFormField(
      controller: _titleController,
      decoration: _textFieldDecoration(
        hintText: 'E.g., Missed garbage collection',
        icon: Icons.title,
        helperText: 'A brief title describing the issue',
      ),
      textCapitalization: TextCapitalization.sentences,
      validator: (value) => value?.isEmpty ?? true ? 'Please enter a title' : null,
    );
  }

  Widget _buildDescriptionField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          controller: _descriptionController,
          maxLines: 5,
          maxLength: 500,
          textCapitalization: TextCapitalization.sentences,
          decoration: _textFieldDecoration(
            hintText: 'Describe the issue in detail...',
            icon: Icons.description,
            helperText: 'Include when it started, how it affects you, etc.',
          ),
          validator: (value) => value?.isEmpty ?? true ? 'Please enter a description' : null,
        ),
        SizedBox(height: 8),
        Text(
          'Tip: Be specific and include relevant details to help us resolve your issue faster.',
          style: TextStyle(color: Colors.grey[600], fontSize: 12, fontStyle: FontStyle.italic),
        ),
      ],
    );
  }

  Widget _buildPhotoSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.photo_library, color: Colors.blue[900], size: 20),
            SizedBox(width: 8),
            Text(
              'Add Photos (Optional)',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.blue[900],
              ),
            ),
          ],
        ),
        SizedBox(height: 8),
        Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.blue[50],
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.blue[100]!),
          ),
          child: Text(
            'Photos help us understand and resolve your issue faster. You can add up to 5 photos.',
            style: TextStyle(color: Colors.blue[800], fontSize: 13),
          ),
        ),
        SizedBox(height: 16),
        _buildPhotoGrid(),
        if (_photos.isEmpty)
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 20.0),
              child: Column(
                children: [
                  Icon(Icons.photo_camera, size: 48, color: Colors.grey[400]),
                  SizedBox(height: 8),
                  Text(
                    'No photos added yet',
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                  SizedBox(height: 16),
                  ElevatedButton.icon(
                    icon: Icon(Icons.add_a_photo),
                    label: Text('ADD PHOTOS'),
                    onPressed: _addPhoto,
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
            ),
          ),
        if (_photos.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '${_photos.length}/5 photos added',
                  style: TextStyle(color: Colors.grey[600], fontSize: 13),
                ),
                SizedBox(width: 8),
                if (_photos.length < 5)
                  TextButton.icon(
                    icon: Icon(Icons.add_a_photo, size: 16),
                    label: Text('Add more'),
                    onPressed: _addPhoto,
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.blue[900],
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      visualDensity: VisualDensity.compact,
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildPhotoGrid() {
    if (_photos.isEmpty) return SizedBox.shrink();
    
    return GridView.count(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      crossAxisCount: 3,
      crossAxisSpacing: 8,
      mainAxisSpacing: 8,
      children: [
        ..._photos.map((photo) => _buildPhotoThumbnail(photo)),
        if (_photos.length < 5) _buildAddPhotoButton(),
      ],
    );
  }

  Widget _buildPhotoThumbnail(String photoUrl) {
    return Stack(
      children: [
        GestureDetector(
          onTap: () => _previewPhoto(photoUrl),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey[300]!),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                photoUrl,
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Center(
                    child: CircularProgressIndicator(
                      value: loadingProgress.expectedTotalBytes != null
                          ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                          : null,
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.blue[900]!),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
        Positioned(
          top: 4,
          right: 4,
          child: GestureDetector(
            onTap: () => setState(() => _photos.remove(photoUrl)),
            child: Container(
              padding: EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.red[600],
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 2,
                    offset: Offset(0, 1),
                  ),
                ],
              ),
              child: Icon(Icons.close, size: 14, color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAddPhotoButton() {
    return GestureDetector(
      onTap: _addPhoto,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey[300]!),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.add_a_photo, color: Colors.blue[900], size: 24),
            ),
            SizedBox(height: 8),
            Text(
              'Add Photo',
              style: TextStyle(fontSize: 12, color: Colors.blue[900], fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          controller: _contactController,
          keyboardType: TextInputType.phone,
          decoration: _textFieldDecoration(
            hintText: '+94 71 234 5678',
            icon: Icons.phone,
            helperText: 'We may contact you for more information',
          ),
          validator: (value) {
            if (value == null || value.isEmpty)
              return 'Please enter contact number';
            if (!RegExp(r'^\+94[0-9]{9}$').hasMatch(value.replaceAll(' ', ''))) {
              return 'Enter valid SL phone number (+94XXXXXXXXX)';
            }
            return null;
          },
        ),
        SizedBox(height: 8),
        Row(
          children: [
            Icon(Icons.privacy_tip_outlined, size: 14, color: Colors.grey[600]),
            SizedBox(width: 4),
            Expanded(
              child: Text(
                'Your contact information will only be used for this report and will not be shared.',
                style: TextStyle(color: Colors.grey[600], fontSize: 12),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildReviewSummary() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Report Summary',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.blue[900],
            ),
          ),
          Divider(),
          _buildSummaryItem('Issue Type', _selectedIssueType),
          _buildSummaryItem('Location', _location),
          _buildSummaryItem('Title', _titleController.text.isEmpty ? '(Not provided)' : _titleController.text),
          _buildSummaryItem(
            'Description',
            _descriptionController.text.isEmpty
                ? '(Not provided)'
                : _descriptionController.text.length > 100
                    ? '${_descriptionController.text.substring(0, 100)}...'
                    : _descriptionController.text,
          ),
          _buildSummaryItem('Photos', '${_photos.length} attached'),
          _buildSummaryItem('Contact', _contactController.text),
        ],
      ),
    );
  }

  Widget _buildSummaryItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.grey[700],
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }

  // Helper Methods for Decoration
  BoxDecoration _inputDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Colors.grey[300]!),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.03),
          blurRadius: 4,
          offset: Offset(0, 2),
        ),
      ],
    );
  }

  InputDecoration _textFieldDecoration({
    required String hintText,
    IconData? icon,
    String? helperText,
  }) {
    return InputDecoration(
      hintText: hintText,
      helperText: helperText,
      helperStyle: TextStyle(color: Colors.grey[600], fontSize: 12),
      prefixIcon: icon != null ? Icon(icon, color: Colors.blue[900]) : null,
      filled: true,
      fillColor: Colors.white,
      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey[300]!),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey[300]!),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.blue[700]!, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.red[400]!, width: 1),
      ),
    );
  }

  // Event Handlers
  void _showLocationPicker() {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => Container(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Select Location',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.blue[900],
              ),
            ),
            SizedBox(height: 16),
            ListTile(
              leading: Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.my_location, color: Colors.blue[900]),
              ),
              title: Text('Use Current Location'),
              subtitle: Text('Detect your current location automatically'),
              onTap: () {
                Navigator.pop(context);
                setState(() => _location = 'Current Location (detected)');
              },
            ),
            ListTile(
              leading: Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.search, color: Colors.blue[900]),
              ),
              title: Text('Search Location'),
              subtitle: Text('Find a specific address or place'),
              onTap: () {
                Navigator.pop(context);
                // Implement actual search functionality
                setState(() => _location = '123 Main Street, Colombo 05');
              },
            ),
            ListTile(
              leading: Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.map, color: Colors.blue[900]),
              ),
              title: Text('Select on Map'),
              subtitle: Text('Pick a location by tapping on the map'),
              onTap: () {
                Navigator.pop(context);
                // Implement map selection
                setState(() => _location = 'Selected Location on Map');
              },
            ),
          ],
        ),
      ),
    );
  }

  void _previewPhoto(String photoUrl) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        insetPadding: EdgeInsets.all(16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppBar(
              title: Text('Photo Preview'),
              backgroundColor: Colors.blue[900],
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
              ),
              leading: IconButton(
                icon: Icon(Icons.close),
                onPressed: () => Navigator.pop(context),
              ),
              actions: [
                IconButton(
                  icon: Icon(Icons.delete),
                  onPressed: () {
                    setState(() => _photos.remove(photoUrl));
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
            Container(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(context).size.height * 0.6,
              ),
              child: InteractiveViewer(
                minScale: 0.5,
                maxScale: 3.0,
                child: Image.network(
                  photoUrl,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                'Pinch to zoom in/out',
                style: TextStyle(color: Colors.grey[600], fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showHelpDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.help_outline, color: Colors.blue[900]),
            SizedBox(width: 8),
            Text('How to Report an Issue', style: TextStyle(color: Colors.blue[900])),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHelpItem('1', 'Select the issue type and location'),
            _buildHelpItem('2', 'Provide a clear title and detailed description of the issue'),
            _buildHelpItem('3', 'Add photos to help us understand the problem better'),
            _buildHelpItem('4', 'Review your report and provide contact information'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('GOT IT'),
            style: TextButton.styleFrom(
              foregroundColor: Colors.blue[900],
              textStyle: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHelpItem(String number, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: Colors.blue[50],
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                number,
                style: TextStyle(
                  color: Colors.blue[900],
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          SizedBox(width: 12),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }

  Future<void> _addPhoto() async {
    if (_photos.length >= 5) return;

    setState(() => _isSubmitting = true);
    await Future.delayed(Duration(seconds: 1)); // Simulate network call

    setState(() {
      _photos.add('https://picsum.photos/200/300?random=${_photos.length}');
      _isSubmitting = false;
    });
  }

  Future<void> _handleSubmit() async {
    if (_formKey.currentState?.validate() ?? false) {
      setState(() => _isSubmitting = true);

      // Create the report model
      final report = IssueReport(
        issueType: _selectedIssueType,
        title: _titleController.text,
        description: _descriptionController.text,
        location: _location,
        contactNumber: _contactController.text,
        photoUrls: _photos,
      );

      // Here you would typically send to your API
      print('Submitting report: ${report.toJson()}');
      await Future.delayed(Duration(seconds: 2)); // Simulate network call

      setState(() => _isSubmitting = false);

      // Show success dialog instead of snackbar
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: Column(
            children: [
              Icon(Icons.check_circle, color: Colors.green, size: 48),
              SizedBox(height: 16),
              Text(
                'Report Submitted!',
                style: TextStyle(color: Colors.blue[900]),
                textAlign: TextAlign.center,
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Thank you for your report. Your reference number is:',
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 12),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.blue[100]!),
                ),
                child: Text(
                  'CMC-${DateTime.now().millisecondsSinceEpoch.toString().substring(5, 13)}',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.blue[900],
                  ),
                ),
              ),
              SizedBox(height: 16),
              Text(
                'We will review your report and take appropriate action. You can track the status in your report history.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // Close dialog
                Navigator.pop(context); // Go back to previous screen
              },
              child: Text('VIEW REPORT HISTORY'),
              style: TextButton.styleFrom(
                foregroundColor: Colors.blue[900],
                textStyle: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context); // Close dialog
                Navigator.pop(context); // Go back to previous screen
              },
              child: Text('DONE'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue[900],
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ],
        ),
      );
    }
  }
}