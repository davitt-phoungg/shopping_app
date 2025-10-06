import 'package:buildcondition/buildcondition.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_app/shared/components/components.dart';

import '../../../layout/shop_app/cubit/cubit.dart';
import '../../../layout/shop_app/cubit/states.dart';

class SettingsScreen extends StatelessWidget {
  var formKey = GlobalKey<FormState>();
  var nameController = TextEditingController();
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ShopCubit, ShopStates>(
      listener: (context, state) {},
      builder: (context, state) {
        var model = ShopCubit.get(context).userModel;
        if (model?.data != null) {
          nameController.text = model!.data.name ?? '';
          emailController.text = model.data.email ?? '';
          phoneController.text = model.data.phone ?? '';
        }

        return BuildCondition(
          condition: ShopCubit.get(context).userModel != null,
          builder:
              (context) => Padding(
                padding: const EdgeInsets.all(20.0),
                child: Form(
                  key: formKey,
                  child: Column(
                    children: [
                      if (state is ShopLoadingUpdateUserState)
                        LinearProgressIndicator(),
                      SizedBox(height: 20),
                      defaultFormField(
                        controller: nameController,
                        type: TextInputType.name,
                        validate: (String? value) {
                          if (value!.isEmpty) {
                            return 'name must not be empty';
                          }
                          return null;
                        },
                        prefix: Icons.person,
                        label: 'Name',
                      ),
                      SizedBox(height: 20),
                      // emailController
                      defaultFormField(
                        controller: emailController,
                        type: TextInputType.emailAddress,
                        validate: (String? value) {
                          if (value!.isEmpty) {
                            return 'email must not be empty';
                          }
                          if (!value.contains('@')) {
                            return 'email must contain @';
                          }
                          return null;
                        },
                        prefix: Icons.email,
                        label: 'Email',
                      ),
                      SizedBox(height: 20),
                      // phoneController
                      defaultFormField(
                        controller: phoneController,
                        type: TextInputType.phone,
                        validate: (String? value) {
                          if (value!.isEmpty) {
                            return 'phone must not be empty';
                          }
                          if (value.length != 10) {
                            return 'phone must be 10 digits long';
                          }
                          return null;
                        },
                        prefix: Icons.phone,
                        label: 'Phone',
                      ),
                      SizedBox(height: 20),
                      defaultButton(
                        function: () {
                          if (formKey.currentState!.validate()) {
                            ShopCubit.get(context).updateUserData(
                              name: nameController.text,
                              email: emailController.text,
                              password: passwordController.text,
                              phone: phoneController.text,
                            );
                          }
                        },
                        text: 'Update',
                      ),
                      SizedBox(height: 20),
                      defaultButton(
                        function: () {
                          ShopCubit.get(context).getUserData();
                        },
                        text: 'Logout',
                      ),
                    ],
                  ),
                ),
              ),
          fallback: (context) => Center(child: CircularProgressIndicator()),
        );
      },
    );
  }
}
