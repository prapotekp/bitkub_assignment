import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:bitkub_assignment/core/services/session_manager.dart';

void main() {
  late SessionManager sessionManager;
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    sessionManager = SessionManager();
  });

  test('loginSession sets loggedIn to true', () async {
    await sessionManager.loginSession();
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getBool('loggedIn'), isTrue);
  });

  test('isLoggedIn returns false by default', () async {
    final result = await sessionManager.isLoggedIn();
    expect(result, isFalse);
  });

  test('isLoggedIn returns true after loginSession', () async {
    await sessionManager.loginSession();
    final result = await sessionManager.isLoggedIn();
    expect(result, isTrue);
  });

  test('clearSession removes loggedIn key', () async {
    await sessionManager.loginSession();
    await sessionManager.clearSession();
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getBool('loggedIn'), isNull);
  });

  test('isLoggedIn returns false after clearSession', () async {
    await sessionManager.loginSession();
    await sessionManager.clearSession();
    final result = await sessionManager.isLoggedIn();
    expect(result, isFalse);
  });
}
