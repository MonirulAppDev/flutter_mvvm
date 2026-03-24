import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:mvvm_pattern/data/models/user_model.dart';
import 'package:mvvm_pattern/data/repositories/user_repository.dart';
import 'package:mvvm_pattern/viewmodels/user_viewmodel.dart';

import 'user_viewmodel_test.mocks.dart';

@GenerateMocks([UserRepository])
void main() {
  late UserViewModel viewModel;
  late MockUserRepository mockUserRepository;

  setUp(() {
    mockUserRepository = MockUserRepository();
    viewModel = UserViewModel(userRepository: mockUserRepository);
  });

  test('initial state is correct', () {
    expect(viewModel.state, UserState.initial);
    expect(viewModel.users, []);
  });

  test('fetchUsers sets loaded state on success', () async {
    final users = [User(id: 1, name: 'Test User', email: 'test@example.com')];
    when(mockUserRepository.getUsers()).thenAnswer((_) async => users);

    await viewModel.fetchUsers();

    expect(viewModel.state, UserState.loaded);
    expect(viewModel.users, users);
  });

  test('fetchUsers sets error state on failure', () async {
    when(mockUserRepository.getUsers()).thenThrow(Exception('Failed to fetch'));

    await viewModel.fetchUsers();

    expect(viewModel.state, UserState.error);
    expect(viewModel.errorMessage, contains('Failed to fetch'));
  });
}
