import 'package:flutter/material.dart';
import 'package:states/model/user_model.dart';
import 'package:states/utils/enums.dart';

class UsersRepository {
  final List<User> _users = [
    User(name: 'Valentina Garcia', userType: UserTypeEnum.invited),
    User(name: 'Gabriela Ramirez', userType: UserTypeEnum.admin),
    User(name: 'Lucas Benitez', userType: UserTypeEnum.admin),
    User(name: 'Manuel Lopez', userType: UserTypeEnum.invited),
    User(name: 'Catalina Martinez', userType: UserTypeEnum.admin),
    User(name: 'Sofia Sanchez', userType: UserTypeEnum.admin),
    User(name: 'Agustin Munoz', userType: UserTypeEnum.admin),
    User(name: 'Antonella Sanchez', userType: UserTypeEnum.invited),
    User(name: 'Manuel Castro', userType: UserTypeEnum.admin),
    User(name: 'Samuel Rojas', userType: UserTypeEnum.user),
    User(name: 'Juan Acosta', userType: UserTypeEnum.admin),
    User(name: 'Catalina Torres', userType: UserTypeEnum.user),
    User(name: 'Isabella Sanchez', userType: UserTypeEnum.user),
    User(name: 'Mateo Lopez', userType: UserTypeEnum.user),
    User(name: 'Mateo Diaz', userType: UserTypeEnum.user),
    User(name: 'Marcos Flores', userType: UserTypeEnum.admin),
    User(name: 'Victoria Silva', userType: UserTypeEnum.admin),
    User(name: 'Tomas Lopez', userType: UserTypeEnum.invited),
  ];

  Future<List<User>> getUsers() async {
    await Future.delayed(Duration(milliseconds: 400));
    if (_users.isEmpty) throw ErrorDescription('Lista Vacía');
    return _users;
  }

  void removeLast() {
    _users.removeLast();
  }

  void addUser({required String name, required UserTypeEnum userType}) {
    _users.add(User(name: name, userType: userType));
  }
}
