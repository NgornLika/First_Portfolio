import 'package:flutter/material.dart';

const Color kTextPnikColor = Color.fromRGBO(239, 54, 197, 1.0);
const Color kBackgroundColor = Color.fromRGBO(226, 166, 209, 1.0);
const Color kBackgroundheaderColor = Color.fromRGBO(239, 143, 210, 1.0);
const Color kDangerColor = Color.fromRGBO(232, 101, 65, 1.0);
const Color kCaptionColor = Color.fromRGBO(41, 39, 41, 1.0);

// Lets replace all static sizes
const double kDesktopMaxWidth = 1000.0;
const double kTabletMaxWidth = 760.0;
double getMobileMaxWidth(BuildContext context) =>
    MediaQuery.of(context).size.width * .8;
