import 'package:flutter/material.dart';

enum NavTab {
  home,
  chat,
  calls,
  notifications,
  profile,
}

class NavItem {
  final NavTab tab;
  final String label;
  final IconData icon;
  final IconData activeIcon;

  const NavItem({
    required this.tab,
    required this.label,
    required this.icon,
    required this.activeIcon,
  });

  static const List<NavItem> items = [
    NavItem(
      tab: NavTab.home,
      label: 'Home',
      icon: Icons.home_outlined,
      activeIcon: Icons.home,
    ),
    NavItem(
      tab: NavTab.chat,
      label: 'Chat',
      icon: Icons.chat_bubble_outline,
      activeIcon: Icons.chat_bubble,
    ),
    NavItem(
      tab: NavTab.calls,
      label: 'Calls',
      icon: Icons.call_outlined,
      activeIcon: Icons.call,
    ),
    NavItem(
      tab: NavTab.notifications,
      label: 'Alerts',
      icon: Icons.notifications_none,
      activeIcon: Icons.notifications,
    ),
    NavItem(
      tab: NavTab.profile,
      label: 'Profile',
      icon: Icons.person_outline,
      activeIcon: Icons.person,
    ),
  ];
}