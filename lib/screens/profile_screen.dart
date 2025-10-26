import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2D2440),
      appBar: AppBar(
        backgroundColor: const Color(0xFF3A2D52),
        elevation: 0,
        title: const Text('Profile'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          children: [
            // Profile avatar
            CircleAvatar(
              radius: 48,
              backgroundColor: const Color(0xFF5A9FDB),
              child: const CircleAvatar(
                radius: 46,
                backgroundImage: AssetImage('assets/images/user_profile.png'), // Put a profile picture at this path, or use NetworkImage
                backgroundColor: Colors.white,
              ),
            ),
            const SizedBox(height: 18),
            // Name
            const Text(
              'Mahek Verma',
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            // Email
            Text(
              'mv8341@srmist.edu',
              style: TextStyle(
                color: Colors.white.withOpacity(0.7),
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 16),
            // Bio / Short summary
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFF362B4E),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'Event Enthusiast | Techie | CS23\nLoves organizing and attending campus events!',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 30),

            // Statistics Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStat("Events", "8"),
                _buildStat("Attended", "15"),
                _buildStat("RSVP'd", "3"),
              ],
            ),
            const SizedBox(height: 28),

            // Settings/Actions
            ListTile(
              leading: const Icon(Icons.edit, color: Color(0xFF5A9FDB)),
              title: const Text('Edit Profile', style: TextStyle(color: Colors.white)),
              trailing: const Icon(Icons.chevron_right, color: Colors.white38),
              onTap: () {}, // Add edit action
            ),
            ListTile(
              leading: const Icon(Icons.lock_outline, color: Color(0xFF5A9FDB)),
              title: const Text('Change Password', style: TextStyle(color: Colors.white)),
              trailing: const Icon(Icons.chevron_right, color: Colors.white38),
              onTap: () {}, // Add change pw action
            ),
            ListTile(
              leading: const Icon(Icons.settings, color: Color(0xFF5A9FDB)),
              title: const Text('Settings', style: TextStyle(color: Colors.white)),
              trailing: const Icon(Icons.chevron_right, color: Colors.white38),
              onTap: () {}, // Add settings
            ),
            const Divider(color: Colors.white38, height: 36, thickness: 0.5),
            ListTile(
              leading: const Icon(Icons.exit_to_app, color: Colors.redAccent),
              title: const Text('Logout', style: TextStyle(color: Colors.redAccent)),
              onTap: () {}, // Add logout logic
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStat(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Color(0xFF5A9FDB),
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 13,
          ),
        ),
      ],
    );
  }
}
