import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_project/Authentication_firebase/Home%20screen.dart';
import 'package:firebase_project/Authentication_firebase/Login_page.dart';
import 'package:firebase_project/Authentication_firebase/Login_signup_page.dart';
import 'package:firebase_project/Phonename.dart';
import 'package:firebase_project/Product_1st_page.dart';
import 'package:firebase_project/Product_add.dart';
import 'package:firebase_project/Todo_app_add_fruits.dart';
import 'package:firebase_project/Todo_app_firebase.dart';
import 'package:firebase_project/firebase_options.dart';
import 'package:firebase_project/new%20auth/Loginpage.dart';
import 'package:firebase_project/new_todo_app.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: LoginScreen(),
    );
  }
}
