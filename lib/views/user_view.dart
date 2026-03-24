import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/user_viewmodel.dart';
import '../di/service_locator.dart';

class UserView extends StatelessWidget {
  const UserView({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => getIt<UserViewModel>()..fetchUsers(),
      child: Scaffold(
        appBar: AppBar(title: const Text('MVVM Users Demo')),
        body: Consumer<UserViewModel>(
          builder: (context, viewModel, child) {
            switch (viewModel.state) {
              case UserState.loading:
                return const Center(child: CircularProgressIndicator());
              case UserState.error:
                return Center(child: Text('Error: ${viewModel.errorMessage}'));
              case UserState.loaded:
                return ListView.builder(
                  itemCount: viewModel.users.length,
                  itemBuilder: (context, index) {
                    final user = viewModel.users[index];
                    return ListTile(
                      title: Text(user.name),
                      subtitle: Text(user.email),
                    );
                  },
                );
              default:
                return const Center(child: Text('Press button to load users'));
            }
          },
        ),
        floatingActionButton: Consumer<UserViewModel>(
          builder: (context, viewModel, child) {
            return FloatingActionButton(
              onPressed: () => viewModel.fetchUsers(),
              child: const Icon(Icons.refresh),
            );
          },
        ),
      ),
    );
  }
}
