class AuthService {
  static const String _demoEmail = "test@example.com";
  static const String _demoPassword = "123456";

  static bool login(String email, String password) {
    return email == _demoEmail && password == _demoPassword;
  }

  static bool signup(String email, String password) {
    // for demo: always succeed
    return true;
  }
}
