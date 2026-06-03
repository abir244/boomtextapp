import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/nav_items.dart';
import '../../viewmodels/main_nav_viewmodel.dart';
import '../home/home_screen.dart';
import '../chat/chat_list_screen.dart';
import '../call/call_screen.dart';
import '../notifications/notification_screen.dart';
import '../profile/profile_screen.dart';
import 'main_nav_bar.dart';

class MainScreen extends ConsumerWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentTab = ref.watch(mainNavViewModelProvider);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.purple.shade900,
              Colors.blue.shade900,
              Colors.teal.shade800,
            ],
          ),
        ),
        child: _getBodyForTab(currentTab),
      ),
      bottomNavigationBar: const MainNavBar(),
    );
  }

  Widget _getBodyForTab(NavTab tab) {
    switch (tab) {
      case NavTab.home:
        return const HomeScreen();
      case NavTab.chat:
        return const ChatListScreen();
      case NavTab.calls:
        return const CallScreen();
      case NavTab.notifications:
        return const NotificationScreen();
      case NavTab.profile:
        return const ProfileScreen();
    }
  }
}