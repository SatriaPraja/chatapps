import 'package:chatapps/app/service/auth.dart';
import 'package:chatapps/app/widgets/myButton.dart';
import 'package:chatapps/app/widgets/myTextfield.dart';
import 'package:chatapps/app/routes/app_pages.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/login_page_controller.dart';

class LoginPageView extends GetView<LoginPageController> {


  void login() async {
    final authService = AuthService();

    try {
      await authService.signInWithEmailPassword(
          controller.emailC.text, controller.passC.text);
      Get.offAllNamed(Routes.HOME);
    } catch (e) {
      Get.defaultDialog(title: e.toString());
    }
  }

  LoginPageView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      body: Center(
          child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // logo
          Icon(
            Icons.message,
            size: 60,
            color: Theme.of(context).colorScheme.primary,
          ),

          SizedBox(height: 50),

          // welcome back message
          Text(
            "Welcome back, you've been missed!",
            style: TextStyle(
              fontSize: 16,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),

          SizedBox(height: 20),

          // email textfield
          MyTextField(
            title: "Email",
            obs: false,
            controller: controller.emailC,
          ),

          SizedBox(
            height: 10,
          ),

          // password textfield
          MyTextField(
            title: "Password",
            obs: true,
            controller: controller.passC,
          ),
          SizedBox(
            height: 20,
          ),

          // login button
          myButton(
            title: "Login",
            onTap: () => login(),
          ),

          SizedBox(
            height: 20,
          ),

          // sign up
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Not a member? ",
                  style:
                      TextStyle(color: Theme.of(context).colorScheme.primary)),
              GestureDetector(
                onTap: () => Get.toNamed(Routes.REGISTER_PAGE),
                child: Text(
                  "Register Now",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              )
            ],
          )
        ],
      )),
    );
  }
}
