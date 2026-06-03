import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/nav_items.dart';
import '../../viewmodels/main_nav_viewmodel.dart';

class MainNavBar extends ConsumerWidget {
  const MainNavBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentTab = ref.watch(mainNavViewModelProvider);

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white.withOpacity(0.2),
            Colors.white.withOpacity(0.05),
          ],
        ),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
        border: Border(
          top: BorderSide(
            color: Colors.white.withOpacity(0.2),
            width: 1,
          ),
        ),
      ),
      child: NavigationBar(
        selectedIndex: NavItem.items.indexWhere((item) => item.tab == currentTab),
        onDestinationSelected: (index) {
          final selectedTab = NavItem.items[index].tab;
          ref.read(mainNavViewModelProvider.notifier).selectTab(selectedTab);
        },
        backgroundColor: Colors.transparent,
        elevation: 0,
        indicatorColor: Colors.white.withOpacity(0.2),
        surfaceTintColor: Colors.transparent,
        destinations: NavItem.items.map((item) {
          return NavigationDestination(
            icon: Icon(item.icon),
            selectedIcon: Icon(item.activeIcon),
            label: item.label,
          );
        }).toList(),
      ),
    );
  }
}