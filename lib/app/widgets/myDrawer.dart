import 'package:chatapps/app/routes/app_pages.dart';
import 'package:chatapps/app/service/auth.dart';
import 'package:chatapps/app/service/chat.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class myDrawer extends StatelessWidget {
  final String senderEmail;

  final ChatService chatService = ChatService();
  final AuthService authService = AuthService();
  myDrawer({required this.senderEmail});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              // logo
              DrawerHeader(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Center(
                      child: Icon(
                        Icons.message,
                        size: 40,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                    Text(senderEmail)
                  ],
                ),
              ),
              // home list
              Padding(
                padding: EdgeInsets.only(left: 20),
                child: ListTile(
                  title: Text("H O M E"),
                  leading: Icon(Icons.home),
                  onTap: () {
                    Get.back();
                  },
                ),
              ),

              //settings
              Padding(
                padding: EdgeInsets.only(left: 20),
                child: ListTile(
                  title: Text("S E T T I N G S"),
                  leading: Icon(
                    Icons.settings,
                  ),
                  onTap: () => Get.toNamed(Routes.SETTINGS),
                ),
              ),
            ],
          ),

          // logout
          Padding(
            padding: EdgeInsets.only(left: 20, bottom: 20),
            child: ListTile(
              title: Text("L O G O U T"),
              leading: Icon(
                Icons.logout,
              ),
              onTap: () => authService.logout(),
            ),
          )
        ],
      ),
    );
  }
}
