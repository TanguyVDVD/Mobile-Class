import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String result = "";

  Future<void> _initFilm() async {
    //await Future.delayed(const Duration(seconds: 3));
    const url = "https://sebstreb.github.io/flutter-fiche-5/ghibli-films";
    try {
      setState(() => result = "Loading, please wait…"); // Uncompleted
      await Future.delayed(const Duration(seconds: 3));
      var response = await http.get(Uri.parse(url));
      setState(() => result = response.body); // Completed with a value
    } catch (error) {
      setState(() => result = error.toString()); // Completed with an error
    }
  }

  @override
  void initState() {
    super.initState();
    _initFilm();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Studio Ghibli Movies")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(child: SingleChildScrollView(child: Center(child: Text(result)))),
          ],
        ),
      ),
    );
  }
}
