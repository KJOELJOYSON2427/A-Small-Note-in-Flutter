


import 'package:cuperico/dialogs/views/login.dart';
import 'package:cuperico/dialogs/views/password.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import 'email.dart';

class LoginView extends HookWidget {
  final OnLoginTapped onLoginTapped;
  const LoginView({required this.onLoginTapped, super.key});

  @override
  Widget build(BuildContext context) {
    final emailController =useTextEditingController();
    final passwordController=useTextEditingController();

    return Padding(padding: const EdgeInsets.all(8.0),
      child: Column(
         children: [
           EmailTextField(emailController: emailController),
           PasswordTextField(passwordController: passwordController,),
           LoginButton(emailController: emailController,
               passwordController: passwordController,
               onLoginTapped: onLoginTapped)
         ],

    ),
    );
  }
}
