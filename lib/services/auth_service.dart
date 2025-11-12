import '../models/user.dart';

class AuthService {
  User? login(String username, String password) {
    if (username == 'test' && password == '1234') {
      return User(id: 'u1', name: 'Test User');
    }
    return null;
  }
}
