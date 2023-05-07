import 'dart:collection';

import 'package:ex4/models/article.dart';
import 'package:flutter/material.dart';

class ArticleViewModel extends ChangeNotifier {

   final Map<int, Article> arrayArticle = HashMap();

  late bool _visible;

  bool get isVisible => _visible;


  void addInList(Article article) {
    arrayArticle.putIfAbsent(article.id, () => article);
    notifyListeners();
  }

  void removeInList(int id) {
    arrayArticle.remove(id);
    notifyListeners();
  }

  Article? getById(id) {
    return arrayArticle[id];
  }

  void setAnArticleRead(id) {
    arrayArticle[id]!.read=true;
    notifyListeners();
  }

  void setAnArticleUnRead(id) {
    arrayArticle[id]!.read=false;
    notifyListeners();
  }

  void modifyVisibility() {
    if (_visible) _visible=false;
    if (!_visible) _visible=true;
    notifyListeners();
  }

}