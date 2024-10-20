import 'package:flutter/cupertino.dart';

class HomeTabsModel {
  final String activeImage;
  final String unActiveImage;
  final Widget page;

  HomeTabsModel({
    required this.page,
    required this.activeImage,
    required this.unActiveImage,
  });
}
