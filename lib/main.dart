import 'package:chatapps/app/service/auth.dart';
import 'package:chatapps/app/theme/theme-provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:provider/provider.dart';

import 'app/routes/app_pages.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
      options: FirebaseOptions(
    apiKey: "AIzaSyCLZrIYmqkSNoYPQSsxuj8ddAQRyC4kRCY",
          
          projectId: "chatapp-246bb",
          storageBucket: "chatapp-246bb.appspot.com",
          messagingSenderId: "1056806003285",
          appId: "1:1056806003285:web:4cabf932a81a9bf015aadc",
       
  ));
  runApp(ChangeNotifierProvider(
    create: (context) => ThemeProvider(),
    child: MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  final authService = AuthService();
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: authService.streamAuthStatus,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.active) {
          print(snapshot.data);
          return Consumer<ThemeProvider>(
            builder: (context, themeProvider, child) {
              return GetMaterialApp(
                debugShowCheckedModeBanner: false,
                theme: themeProvider.themeData,
                title: "Application",
                initialRoute: snapshot.data !=
                        null // && snapshot.data!.emailVerified == true
                    ? Routes.HOME
                    : Routes.LOGIN_PAGE,
                getPages: AppPages.routes,
              );
            },
          );
        }
        return const CircularProgressIndicator();
      },
    );
  }
}
