import 'package:flutter/material.dart';

class BannerEntity {
  final String id;
  final String title;
  final String subtitle;
  final String ctaLabel;
  final String deepLink;
  final Color bgColorStart;
  final Color bgColorEnd;
  final String? imageUrl;

  const BannerEntity({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.ctaLabel,
    required this.deepLink,
    required this.bgColorStart,
    required this.bgColorEnd,
    this.imageUrl,
  });
}
