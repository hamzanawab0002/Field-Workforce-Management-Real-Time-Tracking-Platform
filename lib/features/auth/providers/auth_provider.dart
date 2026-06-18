import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fieldpulse/shared/models/user.dart';

class AuthState {
  final User? user;
  final bool isLoading;

  const AuthState({this.user, this.isLoading = false});

  bool get isAuthenticated => user != null;
}

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(const AuthState());

  Future<void> login(Role role) async {
    state = const AuthState(isLoading: true);
    await Future.delayed(const Duration(milliseconds: 500));
    
    User? user;
    switch (role) {
      case Role.employee:
        user = User.employee();
        break;
      case Role.supervisor:
        user = User.supervisor();
        break;
      case Role.admin:
        user = User.admin();
        break;
    }
    
    state = AuthState(user: user);
  }

  void logout() {
    state = const AuthState();
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});
