import 'package:flutter/material.dart';

class ReactionPicker extends StatelessWidget {
  const ReactionPicker({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Text('👍'),
        Text('❤️'),
        Text('😂'),
      ],
    );
  }
}
