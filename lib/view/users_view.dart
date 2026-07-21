import 'package:flutter/material.dart';
import 'package:states/utils/enums.dart';
import 'package:states/states/users_states.dart';
import 'package:states/viewModel/users_view_model.dart';

class Users extends StatefulWidget {
  const Users({super.key});

  @override
  State<Users> createState() => _UsersState();
}

class _UsersState extends State<Users> {
  final _usersViewModel = UsersViewModel();
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _usersViewModel.getUsers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Lista de Usuarios'),
        actions: [
          IconButton(
            onPressed: () =>
                _usersViewModel.launchError('Error lanzado manualmente'),
            icon: Icon(Icons.error),
          ),
          IconButton(
            onPressed: () => _usersViewModel.getUsers(),
            icon: Icon(Icons.replay_outlined),
          ),
          IconButton(
            onPressed: _usersViewModel.removeLast,
            icon: Icon(Icons.remove),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          crossAxisAlignment: .center,
          children: [
            ValueListenableBuilder(
              valueListenable: _usersViewModel.state,
              builder: (BuildContext context, dynamic state, Widget? child) {
                if (state is UsersIsLoadingState) {
                  return Column(
                    children: [
                      CircularProgressIndicator(),
                      SizedBox(height: 12),
                      Text('Cargando usuarios..'),
                    ],
                  );
                }

                if (state is UsersSuccessState) {
                  return Expanded(
                    child: ListView.builder(
                      itemCount: state.users.length,
                      controller: _scrollController,
                      itemBuilder: (context, index) {
                        return ListTile(
                          title: Text(state.users[index].name),
                          subtitle: Text(state.users[index].userType.name),
                          leading: Icon(switch (state.users[index].userType) {
                            UserTypeEnum.admin => Icons.admin_panel_settings,
                            UserTypeEnum.user => Icons.person,
                            UserTypeEnum.invited => Icons.person_outline,
                          }),
                        );
                      },
                    ),
                  );
                }

                if (state is UsersErrorState) {
                  return Text(state.errorMessage);
                }

                return SizedBox.shrink();
              },
            ),
          ],
        ),
      ),
    );
  }
}
