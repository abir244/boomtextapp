import 'package:flutter/material.dart';

class CallControls extends StatelessWidget {
  const CallControls({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.mic),
        Icon(Icons.videocam),
        Icon(Icons.call_end, color: Colors.red),
      ],
    );
  }
}
