import 'package:flutter/material.dart';
import 'package:keys/pages/animated_text.dart';
import 'package:keys/pages/list_keys_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: ListKeysPage(),
    );
  }
}
