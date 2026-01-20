import 'package:uuid/uuid.dart';
import '../models/user.dart';

class UserService {
  static final UserService _instance = UserService._internal();
  late List<User> _users = [];
  User? _currentUser;

  factory UserService() {
    return _instance;
  }

  UserService._internal() {
    _initializeDefaultUsers();
  }

  void _initializeDefaultUsers() {
    _users = [
      User(
        id: '1',
        email: 'alice@example.com',
        password: 'password123',
        name: 'Alice Martin',
        createdAt: DateTime.now(),
      ),
      User(
        id: '2',
        email: 'bob@example.com',
        password: 'password123',
        name: 'Bob Dupont',
        createdAt: DateTime.now(),
      ),
      User(
        id: '3',
        email: 'marie@example.com',
        password: 'password123',
        name: 'Marie Leclerc',
        createdAt: DateTime.now(),
      ),
      User(
        id: '4',
        email: 'jean@example.com',
        password: 'password123',
        name: 'Jean Rousseau',
        createdAt: DateTime.now(),
      ),
    ];
  }

  List<User> getAllUsers() {
    return _users;
  }

  User? getCurrentUser() {
    return _currentUser;
  }

  bool loginUser(String email, String password) {
    try {
      final user = _users.firstWhere(
        (u) => u.email == email && u.password == password,
      );
      _currentUser = user;
      return true;
    } catch (e) {
      return false;
    }
  }

  bool loginAsAnonymous() {
    _currentUser = User(
      id: const Uuid().v4(),
      email: 'anonymous_${DateTime.now().millisecondsSinceEpoch}',
      password: '',
      name: 'Utilisateur anonyme',
      createdAt: DateTime.now(),
    );
    return true;
  }

  bool createUser(String email, String password, String name) {
    // Vérifier si l'email existe déjà
    if (_users.any((u) => u.email == email)) {
      return false;
    }

    final newUser = User(
      id: const Uuid().v4(),
      email: email,
      password: password,
      name: name,
      createdAt: DateTime.now(),
    );

    _users.add(newUser);
    _currentUser = newUser;
    return true;
  }

  void logout() {
    _currentUser = null;
  }
}
