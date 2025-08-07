class Event {
  final String id;
  final String title;
  final String description;
  final DateTime start;
  final DateTime end;

  Event({
    required this.id,
    required this.title,
    required this.description,
    required this.start,
    required this.end,
  });

  factory Event.fromMap(Map<String, dynamic> map) {
    return Event(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      start: DateTime.parse(map['start_time']),
      end: DateTime.parse(map['end_time']),
    );
  }
}
