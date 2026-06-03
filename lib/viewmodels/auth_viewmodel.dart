import 'package:flutter_riverpod/flutter_riverpod.dart';

final authViewModelProvider = StateNotifierProvider<AuthViewModel, AuthState>((ref) {
  return AuthViewModel();
});

class AuthViewModel extends StateNotifier<AuthState> {
  AuthViewModel() : super(AuthState.initial());

  void login(String email, String password) {
    state = state.copyWith(isLoading: true);
    // Mock login logic - accepts any input for demo
    Future.delayed(const Duration(milliseconds: 500), () {
      state = state.copyWith(
        isLoading: false,
        isAuthenticated: true,
        user: User(
          id: 1,
          name: email.contains('@') ? email.split('@')[0] : email,
          email: email.contains('@') ? email : '$email@example.com',
        ),
      );
    });
  }

  void register(String name, String email, String password) {
    state = state.copyWith(isLoading: true);
    Future.delayed(const Duration(seconds: 1), () {
      state = state.copyWith(isLoading: false, isAuthenticated: true, user: User.mock(1));
    });
  }

  void logout() {
    state = AuthState.initial();
  }
}

class AuthState {
  final bool isLoading;
  final bool isAuthenticated;
  final User? user;
  final String? error;

  AuthState({
    required this.isLoading,
    required this.isAuthenticated,
    this.user,
    this.error,
  });

  factory AuthState.initial() {
    return AuthState(
      isLoading: false,
      isAuthenticated: false,
      user: null,
      error: null,
    );
  }

  AuthState copyWith({
    bool? isLoading,
    bool? isAuthenticated,
    User? user,
    String? error,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      user: user ?? this.user,
      error: error ?? this.error,
    );
  }
}

class User {
  final int id;
  final String name;
  final String email;

  User({required this.id, required this.name, required this.email});

  factory User.mock(int id) {
    return User(id: id, name: 'John Doe', email: 'john@example.com');
  }
}
