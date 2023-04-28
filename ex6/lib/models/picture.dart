import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class Picture {
  static const baseUrl = "https://unreal-api.azurewebsites.net/photos";

  final int id;
  final String thumbnailUrl;
  final String title;

  const Picture(this.id, this.thumbnailUrl, this.title);

  Picture.fromJson(Map<String, dynamic> jsonObj)
      : this(
    jsonObj["id"],
    jsonObj["thumbnailUrl"] ?? "Is Null",
    jsonObj["title"] ?? "Is Null",

  );

  @override
  String toString() =>
      'Picture: $title, url : $thumbnailUrl, id : $id';

  static Future<void> addPicture(String title, String url) async {
    
    Uri urlPicture = Uri.parse(Picture.baseUrl);
    String output = jsonEncode({
      'title': title,
      'thumbnailUrl': url,
    });
    http.post(urlPicture, body: output, headers: {'Content-type': 'application/json'});
  }

  static Future<List<Picture>> fetchPictures() async {

    var response = await http.get(Uri.parse("$baseUrl/"));

    if (response.statusCode != 200) {
      throw Exception("Error ${response.statusCode} fetching pictures");
    }

    return compute((input) {
      final jsonList = jsonDecode(input);
      return jsonList.map<Picture>((jsonObj) => Picture.fromJson(jsonObj)).toList();
    }, response.body);
  }

}
