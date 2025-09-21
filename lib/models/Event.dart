class Event {
  final String date;
  final String title;
  final String locationTime;
  final String description;
  final bool isFeatured;
  final String organizer;

  Event({
    required this.date,
    required this.title,
    required this.locationTime,
    required this.description,
    this.isFeatured = false,
    this.organizer = '',
  });
}

class EventMonth {
  final String monthYear;
  final List<Event> featuredEvents;
  final List<Event> upcomingEvents;

  EventMonth({
    required this.monthYear,
    required this.featuredEvents,
    required this.upcomingEvents,
  });
}
