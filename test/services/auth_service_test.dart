import 'package:flutter_test/flutter_test.dart';
import 'package:bitkub_assignment/core/services/auth_service.dart';

void main() {
  late AuthService authService;

  setUp(() {
    authService = AuthService();
  });

  test('login returns true with correct phone and password', () {
    expect(authService.login('123456789', 'password'), isTrue);
  });

  test('login returns false with incorrect phone', () {
    expect(authService.login('987654321', 'password'), isFalse);
  });

  test('login returns false with incorrect password', () {
    expect(authService.login('123456789', 'wrongpassword'), isFalse);
  });

  test('login returns false with both incorrect phone and password', () {
    expect(authService.login('987654321', 'wrongpassword'), isFalse);
  });

  test('verifyOtp returns true with correct OTP', () {
    expect(authService.verifyOtp(otp: '1234'), isTrue);
  });

  test('verifyOtp returns false with incorrect OTP', () {
    expect(authService.verifyOtp(otp: '0000'), isFalse);
  });
}
