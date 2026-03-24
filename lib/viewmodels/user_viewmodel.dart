import 'package:flutter/material.dart';
import '../data/models/user_model.dart';
import '../data/repositories/user_repository.dart';

enum UserState { initial, loading, loaded, error }

class UserViewModel extends ChangeNotifier {
  final UserRepository userRepository;

  UserViewModel({required this.userRepository});

  List<User> _users = [];
  List<User> get users => _users;

  UserState _state = UserState.initial;
  UserState get state => _state;

  String _errorMessage = '';
  String get errorMessage => _errorMessage;

  Future<void> fetchUsers() async {
    _state = UserState.loading;
    notifyListeners();

    try {
      _users = await userRepository.getUsers();
      _state = UserState.loaded;
    } catch (e) {
      _errorMessage = e.toString();
      _state = UserState.error;
    }
    notifyListeners();
  }
}
