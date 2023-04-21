import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

import 'models/film.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

enum FetchState { loading, error, done }

class _HomeScreenState extends State<HomeScreen> {

  var state = FetchState.loading;
  var message = "Loading…";
  final List<Film> films = [];

  Future<void> _initFilms() async {
    try {
      var response = await Film.fetchFilms();
      setState(() {
        state = FetchState.done;
        films.addAll(response);
      });
    } catch (error) {
      setState(() {
        state = FetchState.error;
        message = error.toString();
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _initFilms();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Studio Ghibli Movies")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(child: state != FetchState.done
            ? Column(children: [Expanded(child: Center(child: Text(message)))])
        :
            ListView.separated(
        itemCount: films.length,
          itemBuilder: (context, index) => FilmRow(film : films[index]),
          separatorBuilder: (context, index) => const Divider(),
        ),)
          ],
        ),
      ),
    );
  }
}

class FilmRow extends StatelessWidget {
  final Film film;

  const FilmRow({Key? key, required this.film}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(film.title),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(
            film.image,
            width: 100,
          ),
          Text(film.toString())
        ],
      ),
    );
  }
}
