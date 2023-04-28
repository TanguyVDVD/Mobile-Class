import 'package:ex6/view_model/picture_view_model.dart';
import 'package:ex6/views/add_picture.dart';
import 'package:ex6/views/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<PictureViewModel>(
      create: (context) => PictureViewModel(),
      child: MaterialApp(
        title: 'Picture',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        initialRoute: "/home",
        routes: {"/home": (context) => const HomeScreen(),
          "/add_picture": (context) => const FormScreen(),},
      ),
    );
  }
}
