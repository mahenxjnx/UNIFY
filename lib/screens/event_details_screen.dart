import 'package:flutter/material.dart';
import '../models/event.dart';

class EventDetailsScreen extends StatelessWidget {
  final Event event;

  const EventDetailsScreen({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1A2A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2B2240),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Event Details',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Event image with rounded corners
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                event.imageUrl,
                height: 600,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 220,
                  color: Colors.grey.shade800,
                  alignment: Alignment.center,
                  child: const Icon(
                    Icons.event,
                    color: Colors.white54,
                    size: 60,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 18),

            // Title
            Text(
              event.title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 50,
                height: 1.3,
              ),
            ),

            const SizedBox(height: 10),

            // Date & Location Row
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.calendar_today,
                    color: Color(0xFF5A9FDB), size: 30),
                const SizedBox(width: 6),
                Text(
                  event.date,
                  style: const TextStyle(color: Colors.white70, fontSize: 45),
                ),
                const SizedBox(width: 20),
                const Icon(Icons.location_on,
                    color: Color(0xFF5A9FDB), size: 30),
                const SizedBox(width: 6),
                Text(
                  event.location,
                  style: const TextStyle(color: Colors.white70, fontSize: 45),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Category and Attendees Chips
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 10,
              runSpacing: 6,
              children: [
                Chip(
                  label: Text(event.category,
                      style: const TextStyle(color: Colors.white)),
                  backgroundColor: const Color(0xFF5A9FDB),
                ),
                Chip(
                  label: Text('${event.attendees} Attendees',
                      style: const TextStyle(color: Colors.white)),
                  backgroundColor: const Color(0xFF362B4E),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Description
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Description",
                style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontWeight: FontWeight.bold,
                    fontSize: 16),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              event.description,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 14,
                height: 1.6,
              ),
            ),

            const SizedBox(height: 30),

            // Buttons Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Register Button
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF5A9FDB),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 30, vertical: 12),
                  ),
                  icon: const Icon(Icons.event_available, color: Colors.white),
                  label: const Text("Register",
                      style: TextStyle(color: Colors.white)),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Registered for event!')),
                    );
                  },
                ),

                // RSVP Button
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF362B4E),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 28, vertical: 12),
                  ),
                  icon:
                      const Icon(Icons.check_circle_outline, color: Colors.white),
                  label: const Text("RSVP",
                      style: TextStyle(color: Colors.white)),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('RSVP confirmed!')),
                    );
                  },
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Add Reminder Button (for upcoming Notifications screen)
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1D8A83),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                padding:
                    const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
              ),
              icon: const Icon(Icons.notifications_active, color: Colors.white),
              label: const Text("Add Reminder",
                  style: TextStyle(color: Colors.white)),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                      content: Text('Reminder set for this event!')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
