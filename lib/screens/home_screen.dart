import 'package:flutter/material.dart';
import '../models/event.dart';
import '../widgets/event_card.dart';
import '../widgets/category_chip.dart';
import 'add_event_screen.dart';
import 'calendar_screen.dart';
import 'notifications_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  String _selectedCategory = 'All';
  final TextEditingController _searchController = TextEditingController();

  final List<String> _categories = [
    'All',
    'Hackathon',
    'Workshops',
    'Dance',
    'Sports',
    'Cultural'
  ];
  List<Event> _allEvents = [];
  List<Event> _filteredEvents = [];

  @override
  void initState() {
    super.initState();
    _allEvents = Event.getSampleEvents();
    _filteredEvents = _allEvents;
  }

  void _filterEvents(String category) {
    setState(() {
      _selectedCategory = category;
      if (category == 'All') {
        _filteredEvents = _allEvents;
      } else {
        _filteredEvents =
            _allEvents.where((event) => event.category == category).toList();
      }
    });
  }

  void _onBottomNavTap(int index) {
    setState(() => _selectedIndex = index);

    if (index == 1) {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (context) => const CalendarScreen()),
      );
    } else if (index == 2) {
      final List<Map<String, dynamic>> notifications = [
        {
          'type': 'reminder',
          'title': 'Event Reminder',
          'description': 'Don\'t forget the hackathon tomorrow!',
          'time': '10:00 AM',
        },
        {
          'type': 'event',
          'title': 'New Event: Dance Party',
          'description': 'Join us next Friday for a flash mob!',
          'time': 'All day',
        },
      ];

      Navigator.of(context).push(MaterialPageRoute(
          builder: (context) => NotificationScreen(
                notifications: notifications,
              )));
    } else if (index == 3) {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (context) => const ProfileScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: SafeArea(
        child: Column(
          children: [
            // ...your header, search bar, and category chips here...

            Expanded(
              child: _filteredEvents.isEmpty
                  ? Center(child: Text("No events found", style: TextStyle(color: Colors.white)))
                  : GridView.builder(
                      padding: const EdgeInsets.fromLTRB(14, 8, 14, 80),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                        childAspectRatio: 0.68,
                      ),
                      itemCount: _filteredEvents.length,
                      itemBuilder: (context, index) {
                        return EventCard(event: _filteredEvents[index]);
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final newEvent = await Navigator.of(context).push<Event>(
            MaterialPageRoute(builder: (_) => AddEventScreen()),
          );
          if (newEvent != null) {
            setState(() {
              _allEvents.add(newEvent);
              _filterEvents(_selectedCategory);
            });
          }
        },
        tooltip: 'Add Event',
        child: const Icon(Icons.add),
        backgroundColor: const Color(0xFF5A9FDB),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      // ...your bottomNavigationBar...
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
