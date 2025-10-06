import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_app/layout/social_app/cubit/states.dart';
import 'package:shop_app/models/social_app/social_user_model.dart';
import 'package:shop_app/modules/basics_app/users/users_screen.dart';
import 'package:shop_app/modules/shop_app/settings/settings_screen.dart';
import 'package:shop_app/modules/social_app/chats/chats_screen.dart';
import 'package:shop_app/modules/social_app/feeds/feeds_screen.dart';

import '../../../shared/components/constants.dart';
class SocialCubit extends Cubit<SocialStates> {
  SocialCubit() : super(SocialInitialState());

  static SocialCubit get(context) => BlocProvider.of(context);

  SocialUserModel? model;

  void getUserData() {
    if (uId == null || uId.isEmpty) {
      emit(SocialGetUserErrorState("uId is null or empty"));
      return;
    }

    emit(SocialGetUserLoadingState());

    FirebaseFirestore.instance
        .collection('users')
        .doc(uId) // Make sure uId is not empty
        .get()
        .then((value) {
      if (value.data() == null) {
        emit(SocialGetUserErrorState("User data not found"));
        return;
      }

      model = SocialUserModel.fromJson(value.data()!);
      emit(SocialGetUserSuccessState());
    })
        .catchError((error) {
      print("Firestore Error: ${error.toString()}");
      emit(SocialGetUserErrorState(error.toString()));
    });
  }

  int currentIndex = 0;
  List<Widget> screens = [
    FeedsScreen(),
    ChatsScreen(),
    UsersScreen(),
    SettingsScreen(),
  ];

  List<String> titles = [
    'Home',
    'Chat',
    'User',
    'Setting'
  ];

  void changeBottomNav(int index) {
    currentIndex = index;
    emit(SocialChangeBottomNavState());
  }
}