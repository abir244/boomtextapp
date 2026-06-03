import 'package:flutter/material.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/glass_app_bar.dart';

class CallScreen extends StatelessWidget {
  const CallScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: GlassAppBar(
        title: 'Calls',
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () {},
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.only(top: 60, left: 16, right: 16),
          children: [
            _buildCallLog(
              name: 'Sarah Johnson',
              time: 'Today, 10:30 AM',
              type: CallType.video,
              isIncoming: true,
              isMissed: false,
            ),
            _buildCallLog(
              name: 'Michael Chen',
              time: 'Yesterday, 3:45 PM',
              type: CallType.audio,
              isIncoming: false,
              isMissed: false,
            ),
            _buildCallLog(
              name: 'Emma Watson',
              time: 'Yesterday, 11:20 AM',
              type: CallType.video,
              isIncoming: true,
              isMissed: true,
            ),
            _buildCallLog(
              name: 'David Miller',
              time: 'Dec 10, 2023',
              type: CallType.audio,
              isIncoming: true,
              isMissed: false,
            ),
            _buildCallLog(
              name: 'Lisa Anderson',
              time: 'Dec 8, 2023',
              type: CallType.video,
              isIncoming: false,
              isMissed: false,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCallLog({
    required String name,
    required String time,
    required CallType type,
    required bool isIncoming,
    required bool isMissed,
  }) {
    return GlassCard(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: type == CallType.video
                  ? Colors.purple.withOpacity(0.3)
                  : Colors.green.withOpacity(0.3),
              shape: BoxShape.circle,
            ),
            child: Icon(
              type == CallType.video ? Icons.videocam : Icons.call,
              color: Colors.white,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(
                      isIncoming ? Icons.call_received : Icons.call_made,
                      size: 14,
                      color: isMissed
                          ? Colors.red.withOpacity(0.7)
                          : Colors.green.withOpacity(0.7),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      time,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.6),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(
              type == CallType.video ? Icons.videocam : Icons.call,
              color: Colors.white,
            ),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}

enum CallType {
  audio,
  video,
}