import 'package:states/model/user_model.dart';

abstract interface class UserStates {}

final class UsersInitialState extends UserStates {
  List<User> get users => [];
}

final class UsersIsLoadingState extends UserStates {}

final class UsersSuccessState extends UserStates {
  List<User> users;
  UsersSuccessState({required this.users});
}

final class UsersErrorState extends UserStates {
  String errorMessage;
  UsersErrorState({required this.errorMessage});
}
