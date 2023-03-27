import 'package:ex4/views/article_screen.dart';
import 'package:ex4/views/form_screen.dart';
import 'package:ex4/views/list_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Article',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: "/list",
      routes: {
        "/article": (context) => const ArticleScreen(),
        "/list": (context) => const ListScreen(),
        "/form": (context) => const FormScreen(),
      },
    );
  }
}