class AuthService {
  static const String _correctPhone = "123456789";
  static const String _correctPassword = "password";

  bool login(String? phone, String? password) {
    return phone == _correctPhone && password == _correctPassword;
  }

  bool verifyOtp({required String? otp}) {
    return otp == "1234";
  }
}
