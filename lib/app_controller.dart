import 'package:flutter/foundation.dart';

import 'core/models.dart';

class AppController extends ChangeNotifier {
  AppLanguage language = AppLanguage.ar;
  UserRole role = UserRole.patient;
  AppScreen screen = AppScreen.splash;
  LoginState loginState = LoginState.normal;
  SyncState syncState = SyncState.online;
  bool menuOpen = false;

  bool get isArabic => language == AppLanguage.ar;
  String text(String ar, String en) => isArabic ? ar : en;

  void setLanguage(AppLanguage value) {
    language = value;
    notifyListeners();
  }

  void navigate(AppScreen value) {
    screen = value;
    menuOpen = false;
    notifyListeners();
  }

  void setRole(UserRole value) {
    role = value;
    loginState = LoginState.normal;
    navigate(AppScreen.login);
  }

  void setLoginState(LoginState value) {
    loginState = value;
    notifyListeners();
  }

  void setSyncState(SyncState value) {
    syncState = value;
    notifyListeners();
  }

  void toggleMenu([bool? open]) {
    menuOpen = open ?? !menuOpen;
    notifyListeners();
  }

  AppScreen get roleDestination => switch (role) {
        UserRole.patient => AppScreen.home,
        UserRole.field => AppScreen.field,
        UserRole.consultant => AppScreen.consultant,
        UserRole.admin => AppScreen.admin,
      };
}
