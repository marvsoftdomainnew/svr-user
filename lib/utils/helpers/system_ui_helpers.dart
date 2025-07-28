import 'package:flutter/services.dart';
import 'package:flutter/material.dart';

void setSystemUI() {
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
    statusBarColor: Colors.transparent, // Top status bar
    systemNavigationBarColor: Colors.black, // Bottom navigation bar
    systemNavigationBarIconBrightness: Brightness.light, // Bottom icons
    statusBarIconBrightness: Brightness.dark, // Top icons
  ));
}
