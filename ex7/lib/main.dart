import 'package:ex7/view_model/sos_view_model.dart';
import 'package:ex7/views/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<SOSViewModel>(
      create: (context) => SOSViewModel(),
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(primarySwatch: Colors.blue),
        initialRoute: "/first",
        routes: {
          "/first": (context) => const HomeScreen(),
        },
      ),
    );
  }
}
