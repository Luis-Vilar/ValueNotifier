import 'package:flutter/material.dart';
import 'package:states/repository/users_repository.dart';
import 'package:states/states/users_states.dart';

UsersRepository usersRepository = UsersRepository();

class UsersViewModel {
  final ValueNotifier<UserStates> state = ValueNotifier(UsersInitialState());

  Future<void> getUsers() async {
    try {
      state.value = UsersIsLoadingState();
      state.value = UsersSuccessState(users: await usersRepository.getUsers());
    } catch (e) {
      launchError(e.toString());
    }
  }

  void launchError(String message) {
    state.value = UsersErrorState(errorMessage: message);
  }

  void removeLast() async {
    try {
      state.value = UsersIsLoadingState();
      usersRepository.removeLast();
      state.value = UsersSuccessState(users: await usersRepository.getUsers());
    } catch (e) {
      launchError(e.toString());
    }
  }
}
