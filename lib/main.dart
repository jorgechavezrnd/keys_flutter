import 'package:flutter/material.dart';
import 'package:keys/pages/movable_widget_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: MovableWidgetPage(),
    );
  }
}
