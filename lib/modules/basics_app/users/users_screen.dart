import 'package:flutter/material.dart';

import '../../../models/user/user_model.dart';

class UsersScreen extends StatelessWidget {
  List<UserModel> users = [
    UserModel(
      id: 1,
      name: 'Jody Alba',
      phone: '1365864455',
    ),
    UserModel(
      id: 2,
      name: 'Sara Johnson',
      phone: '9876543210',
    ),
    UserModel(
      id: 3,
      name: 'John Doe',
      phone: '1234567890',
    ),
    UserModel(
      id: 4,
      name: 'Jane Smith',
      phone: '9876543210',
    ),
    UserModel(
      id: 5,
      name: 'Bob Johnson',
      phone: '1234567890',
    ),
    UserModel(
      id: 6,
      name: 'Alice Brown',
      phone: '9876543210',
    ),
    UserModel(
      id: 7,
      name: 'David Lee',
      phone: '1234567890',
    ),
    UserModel(
      id: 8,
      name: 'Emily Davis',
      phone: '9876543210',
    ),
    UserModel(
      id: 9,
      name: 'Michael Wilson',
      phone: '1234567890',
    ),
    UserModel(
      id: 10,
      name: 'Olivia Taylor',
      phone: '9876543210',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold();
  }
}
