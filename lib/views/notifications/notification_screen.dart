import 'package:flutter/material.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/glass_app_bar.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: GlassAppBar(
        title: 'Notifications',
        actions: [
          IconButton(
            icon: const Icon(Icons.done_all),
            onPressed: () {},
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.only(top: 60, left: 16, right: 16),
          children: [
            _buildNotificationSection('Today', [
              _buildNotificationItem(
                title: 'New message from Sarah',
                message: 'Hey! Are we still meeting today?',
                time: '10 minutes ago',
                isRead: false,
                icon: Icons.message,
              ),
              _buildNotificationItem(
                title: 'Missed call from Michael',
                message: 'You missed a voice call from Michael',
                time: '1 hour ago',
                isRead: false,
                icon: Icons.call_missed,
              ),
            ]),
            _buildNotificationSection('Yesterday', [
              _buildNotificationItem(
                title: 'Video call reminder',
                message: 'Your scheduled video call starts in 30 minutes',
                time: 'Yesterday, 2:30 PM',
                isRead: true,
                icon: Icons.videocam,
              ),
              _buildNotificationItem(
                title: 'New group created',
                message: 'Alex added you to "Team Meeting" group',
                time: 'Yesterday, 10:15 AM',
                isRead: true,
                icon: Icons.group_add,
              ),
            ]),
            _buildNotificationSection('This Week', [
              _buildNotificationItem(
                title: 'Message reactions',
                message: 'Emma 👍 reacted to your message',
                time: 'Dec 8, 2023',
                isRead: true,
                icon: Icons.emoji_emotions,
              ),
              _buildNotificationItem(
                title: 'File shared',
                message: 'David shared a document',
                time: 'Dec 7, 2023',
                isRead: true,
                icon: Icons.file_copy,
              ),
            ]),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Text(
            title,
            style: TextStyle(
              color: Colors.white.withOpacity(0.9),
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        ...children,
      ],
    );
  }

  Widget _buildNotificationItem({
    required String title,
    required String message,
    required String time,
    required bool isRead,
    required IconData icon,
  }) {
    return GlassCard(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: isRead
                  ? Colors.white.withOpacity(0.1)
                  : Colors.blue.withOpacity(0.3),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: TextStyle(
                          color: isRead
                              ? Colors.white.withOpacity(0.7)
                              : Colors.white,
                          fontWeight: isRead ? FontWeight.normal : FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    Text(
                      time,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.5),
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  message,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.6),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          if (!isRead)
            Container(
              width: 10,
              height: 10,
              decoration: const BoxDecoration(
                color: Colors.blue,
                shape: BoxShape.circle,
              ),
            ),
        ],
      ),
    );
  }
}