class Event {
  final String id;
  final String title;
  final String date;
  final String location;
  final String imageUrl;
  final String category;
  final String description;
  final int attendees;

  Event({
    required this.id,
    required this.title,
    required this.date,
    required this.location,
    required this.imageUrl,
    required this.category,
    required this.description,
    this.attendees = 0,
  });

  // Sample data
  static List<Event> getSampleEvents() {
    return [
      Event(
        id: '1',
        title: 'Flash mob',
        date: '26/10/25',
        location: 'Main ground',
        imageUrl: 'https://images.unsplash.com/photo-1540575467063-178a50c2df87?w=800',
        category: 'Dance',
        description: 'Join us for an exciting flash mob performance',
        attendees: 50,
      ),
      Event(
        id: '2',
        title: 'Hackathon',
        date: '13/1/25',
        location: 'Lab 001',
        imageUrl: 'https://images.unsplash.com/photo-1504384308090-c894fdcc538d?w=800',
        category: 'Hackathon',
        description: '24-hour coding marathon with amazing prizes',
        attendees: 120,
      ),
      Event(
        id: '3',
        title: 'Tech Workshop',
        date: '15/11/25',
        location: 'Room 204',
        imageUrl: 'https://images.unsplash.com/photo-1531482615713-2afd69097998?w=800',
        category: 'Workshops',
        description: 'Learn the latest in AI and Machine Learning',
        attendees: 75,
      ),
      Event(
        id: '4',
        title: 'Dance Competition',
        date: '20/11/25',
        location: 'Auditorium',
        imageUrl: 'https://images.unsplash.com/photo-1508700929628-666bc8bd84ea?w=800',
        category: 'Dance',
        description: 'Show off your moves in our annual dance battle',
        attendees: 200,
      ),
      Event(
        id: '5',
        title: 'AI/ML Bootcamp',
        date: '5/12/25',
        location: 'Lab 102',
        imageUrl: 'https://images.unsplash.com/photo-1485827404703-89b55fcc595e?w=800',
        category: 'Hackathon',
        description: 'Intensive AI/ML training program',
        attendees: 45,
      ),
      Event(
        id: '6',
        title: 'Design Thinking',
        date: '18/11/25',
        location: 'Room 301',
        imageUrl: 'https://images.unsplash.com/photo-1552664730-d307ca884978?w=800',
        category: 'Workshops',
        description: 'Learn design thinking principles',
        attendees: 60,
      ),
    ];
  }
}
