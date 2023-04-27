
import 'package:flutter/material.dart';

import '../models/picture.dart';

class PictureViewModel extends ChangeNotifier {

  Future<List<Picture>> get listPicture => Picture.fetchPictures();

}