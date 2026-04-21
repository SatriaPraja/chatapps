import 'package:flutter/material.dart';

class MyTextField extends StatelessWidget {
  final String title;
  final bool obs;
  final controller;

  const MyTextField({
    required this.title,
    required this.obs,
    required this.controller,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20),
      margin: EdgeInsets.symmetric(horizontal: 10),
     
      child: TextField(
        controller: controller,
        obscureText: obs,
        keyboardType: TextInputType.emailAddress,
        decoration: InputDecoration(
          hintText: title,
          enabledBorder: OutlineInputBorder(
            borderSide:
                BorderSide(color: Theme.of(context).colorScheme.tertiary),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide:
                BorderSide(color: Theme.of(context).colorScheme.primary),
          ),
          filled: true,
          fillColor: Theme.of(context).colorScheme.secondary,
          hintStyle: TextStyle(
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
      ),
    );
  }
}
