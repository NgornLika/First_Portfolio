import 'package:flutter/material.dart';

class HeaderItem {
  final String title;
  final VoidCallback? onTap;
  final bool isButton;
  final String? sectionKey;

  HeaderItem({
    required this.title,
    this.onTap,
    this.isButton = false,
    this.sectionKey,
  });
}

