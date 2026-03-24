import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:mvvm_pattern/data/models/user_model.dart';
import 'package:mvvm_pattern/data/repositories/user_repository.dart';
import 'package:mvvm_pattern/di/service_locator.dart';
import 'package:mvvm_pattern/views/user_view.dart';

import 'user_viewmodel_test.mocks.dart';

@GenerateMocks([UserRepository])
void main() {
  late MockUserRepository mockUserRepository;

  setUp(() {
    getIt.reset();
    mockUserRepository = MockUserRepository();
    getIt.registerLazySingleton<UserRepository>(() => mockUserRepository);
  });

  testWidgets('UserView displays loading and then data', (WidgetTester tester) async {
    final users = [User(id: 1, name: 'John Doe', email: 'john@example.com')];
    
    // Provide a delayed response to test loading state
    when(mockUserRepository.getUsers()).thenAnswer(
      (_) async => Future.delayed(const Duration(milliseconds: 100), () => users),
    );

    await tester.pumpWidget(const MaterialApp(home: UserView()));

    // Check loading state
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await tester.pumpAndSettle();

    // Check loaded state
    expect(find.text('John Doe'), findsOneWidget);
    expect(find.text('john@example.com'), findsOneWidget);
  });
}
