import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/constants/nav_items.dart';

final mainNavViewModelProvider = StateNotifierProvider<MainNavViewModel, NavTab>((ref) {
  return MainNavViewModel();
});

class MainNavViewModel extends StateNotifier<NavTab> {
  MainNavViewModel() : super(NavTab.home);

  void selectTab(NavTab tab) {
    state = tab;
  }

  void goToHome() => state = NavTab.home;
  void goToChat() => state = NavTab.chat;
  void goToCalls() => state = NavTab.calls;
  void goToNotifications() => state = NavTab.notifications;
  void goToProfile() => state = NavTab.profile;
}