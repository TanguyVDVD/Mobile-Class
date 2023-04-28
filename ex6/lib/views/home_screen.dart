import 'package:ex6/view_model/picture_view_model.dart';
import 'package:flutter/material.dart';
import '../models/picture.dart';
import 'package:provider/provider.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

enum FetchState { loading, error, done }

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final view = Provider.of<PictureViewModel>(
      context,
      listen: false,
    );

    List<Picture> sortPicturesById(List<Picture> pictures) {
      pictures.sort((a, b) => b.id.compareTo(a.id));
      return pictures;
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Exercice 6")),
      body: Center(
        child: FutureBuilder<List<dynamic>>(
          future: Future.delayed(
              const Duration(seconds: 4), () => view.listPicture),
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              final sortedPictures =
              sortPicturesById(snapshot.data as List<Picture>);
              return ListView.builder(
                itemCount: sortedPictures.length,
                itemBuilder: (context, index) {
                  final post = sortedPictures[index];
                  return PictureRow(picture: post);
                },
              );
            } else if (snapshot.hasError) {
              return Center(child: Text('${snapshot.error}'));
            } else {
              return Center(
                child: LoadingAnimationWidget.twistingDots(
                  leftDotColor: const Color(0xFF1A1A3F),
                  rightDotColor: const Color(0xFFEA3799),
                  size: 200,
                ),
              );
            }
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, "/add_picture").then((value) => setState(() {}));
        },

        child: const Icon(Icons.image),
      ),
    );
  }
}

class PictureRow extends StatelessWidget {
  final Picture picture;

  const PictureRow({Key? key, required this.picture}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
              " ID : ${picture.id} - Title ${picture.title} - ${picture
                  .thumbnailUrl}"),
          Image.network(
            picture.thumbnailUrl,
            width: 100,
          )
        ],
      ),
    );
  }
}
