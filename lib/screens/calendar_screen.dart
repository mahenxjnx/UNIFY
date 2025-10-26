import 'package:flutter/material.dart';
import '../models/event.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  DateTime selectedDate = DateTime.now();
  late int currentMonth;
  late int currentYear;
  late List<Event> events;

  @override
  void initState() {
    super.initState();
    currentMonth = selectedDate.month;
    currentYear = selectedDate.year;
    events = Event.getSampleEvents();
  }

  DateTime? _parseEventDate(String date) {
    try {
      final parts = date.split('/');
      if (parts.length != 3) return null;
      final day = int.parse(parts[0]);
      final month = int.parse(parts[1]);
      final year = int.parse(parts[2]);
      return DateTime(year < 100 ? 2000 + year : year, month, day);
    } catch (_) {
      return null;
    }
  }

  List<Event> getDayEvents(DateTime date) {
    return events.where((e) {
      final evDate = _parseEventDate(e.date);
      return evDate != null &&
          evDate.year == date.year &&
          evDate.month == date.month &&
          evDate.day == date.day;
    }).toList();
  }

  void _changeMonth(int delta) {
    setState(() {
      currentMonth += delta;
      if (currentMonth > 12) {
        currentMonth = 1;
        currentYear++;
      } else if (currentMonth < 1) {
        currentMonth = 12;
        currentYear--;
      }
    });
  }

  String _getMonthName(int month) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December'
    ];
    return months[month - 1];
  }

  Widget _buildEventListItem(Event e) {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFF3A2D52),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          const Icon(Icons.event, color: Color(0xFF5A9FDB)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              e.title,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final daysInWeek = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];
    final firstDayOfMonth = DateTime(currentYear, currentMonth, 1);
    final lastDayOfMonth = DateTime(currentYear, currentMonth + 1, 0);
    final daysInMonth = lastDayOfMonth.day;
    final startWeekday = firstDayOfMonth.weekday % 7;

    return Scaffold(
      backgroundColor: const Color(0xFF1E1A2A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2B2240),
        title: const Text('Event Calendar',
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        centerTitle: true,
      ),  
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Column(
            children: [
              // MONTH HEADER
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${_getMonthName(currentMonth)} $currentYear',
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  ),
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.chevron_left,
                            color: Colors.white, size: 22),
                        onPressed: () => _changeMonth(-1),
                      ),
                      IconButton(
                        icon: const Icon(Icons.chevron_right,
                            color: Colors.white, size: 22),
                        onPressed: () => _changeMonth(1),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 8),

              // WEEKDAY ROW
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: daysInWeek
                    .map(
                      (day) => SizedBox(
                          width: 40,
                          child: Text(day,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.white.withOpacity(0.6)))),
                    )
                    .toList(),
              ),

              const SizedBox(height: 10),

              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF2D2440),
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: const EdgeInsets.all(8),
                child: LayoutBuilder(builder: (context, constraints) {
                  final cellWidth = constraints.maxWidth / 7;
                  final cellHeight = cellWidth * 1.1;

                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 7,
                      childAspectRatio: cellWidth / cellHeight,
                      crossAxisSpacing: 4,
                      mainAxisSpacing: 4,
                    ),
                    itemCount: 42,
                    itemBuilder: (context, index) {
                      final dayNumber = index - startWeekday + 1;
                      if (dayNumber < 1 || dayNumber > daysInMonth) {
                        return const SizedBox();
                      }

                      final date =
                          DateTime(currentYear, currentMonth, dayNumber);
                      final isSelected = date == selectedDate;
                      final isToday = date.day == DateTime.now().day &&
                          date.month == DateTime.now().month &&
                          date.year == DateTime.now().year;
                      final hasEvent = getDayEvents(date).isNotEmpty;

                      return GestureDetector(
                        onTap: () {
                          setState(() => selectedDate = date);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: isSelected
                                ? const Color(0xFF21808D)
                                : const Color.fromARGB(255, 151, 121, 207),
                            borderRadius: BorderRadius.circular(8),
                            border: isToday
                                ? Border.all(
                                    color: const Color(0xFF5A9FDB), width: 1.5)
                                : null,
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Text(
                                '$dayNumber',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: isSelected
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                ),
                              ),
                              if (hasEvent)
                                Positioned(
                                  bottom: 5,
                                  child: Container(
                                    width: 5,
                                    height: 5,
                                    decoration: const BoxDecoration(
                                      color: Color(0xFF5A9FDB),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                }),
              ),

              const SizedBox(height: 20),

              // EVENTS BELOW CALENDAR
              Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 162, 138, 216),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Events on ${selectedDate.day}/${selectedDate.month}/${selectedDate.year}',
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    ...getDayEvents(selectedDate)
                        .map((e) => _buildEventListItem(e)),
                    if (getDayEvents(selectedDate).isEmpty)
                      const Padding(
                        padding: EdgeInsets.only(top: 8),
                        child: Text('No events',
                            style: TextStyle(color: Colors.white70)),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
