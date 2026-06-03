import 'package:flutter/material.dart';

class ChannelCreateScreen extends StatelessWidget {
  const ChannelCreateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Channel')),
      body: const Center(child: Text('Channel Create Screen')),
    );
  }
}
