import 'package:chatapps/app/service/auth.dart';
import 'package:chatapps/app/widgets/myButton.dart';
import 'package:chatapps/app/widgets/myTextfield.dart';
import 'package:chatapps/app/routes/app_pages.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/register_page_controller.dart';

class RegisterPageView extends GetView<RegisterPageController> {
  void register() async {
    final authService = AuthService();

    if (controller.passC.text == controller.confirmpassC.text) {
      try {
        await authService.signUpWithEmailPassword(
            controller.emailC.text, controller.passC.text);
        Get.offAllNamed(Routes.HOME);
      } catch (e) {
        Get.defaultDialog(title: e.toString());
      }
    } else {
      Get.defaultDialog(
        title: "ERROR",
        middleText: "Password doesn't match",
        onConfirm: () => Get.back(),
        textConfirm: "Ok",
      );
    }
  }

  RegisterPageView({Key? key}) : super(key: key);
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
            "Let's create account for you!",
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

          // confirm password
          SizedBox(
            height: 10,
          ),

          MyTextField(
            title: "Confirm Password",
            obs: true,
            controller: controller.confirmpassC,
          ),
          SizedBox(
            height: 20,
          ),

          // login button
          myButton(
            title: "Register",
            onTap: () => register(),
          ),

          SizedBox(
            height: 20,
          ),

          // sign up
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Already have an account? ",
                  style:
                      TextStyle(color: Theme.of(context).colorScheme.primary)),
              GestureDetector(
                onTap: () => Get.toNamed(Routes.LOGIN_PAGE),
                child: Text(
                  "Login",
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
