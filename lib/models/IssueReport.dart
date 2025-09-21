class IssueReport {
  final String issueType;
  final String title;
  final String description;
  final String location;
  final String contactNumber;
  final List<String> photoUrls;
  final DateTime reportDate;

  IssueReport({
    required this.issueType,
    required this.title,
    required this.description,
    required this.location,
    required this.contactNumber,
    required this.photoUrls,
    DateTime? reportDate,
  }) : reportDate = reportDate ?? DateTime.now();

  // Convert to JSON for API submission
  Map<String, dynamic> toJson() {
    return {
      'issueType': issueType,
      'title': title,
      'description': description,
      'location': location,
      'contactNumber': contactNumber,
      'photoUrls': photoUrls,
      'reportDate': reportDate.toIso8601String(),
    };
  }

  // Create from JSON (optional, for future use)
  factory IssueReport.fromJson(Map<String, dynamic> json) {
    return IssueReport(
      issueType: json['issueType'],
      title: json['title'],
      description: json['description'],
      location: json['location'],
      contactNumber: json['contactNumber'],
      photoUrls: List<String>.from(json['photoUrls']),
      reportDate: DateTime.parse(json['reportDate']),
    );
  }
}