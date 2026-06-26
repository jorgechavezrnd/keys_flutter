import 'package:flutter/material.dart';
import 'package:keys/widgets/counter_button.dart';

class MovableWidgetPage extends StatefulWidget {
  const MovableWidgetPage({super.key});

  @override
  State<MovableWidgetPage> createState() => _MovableWidgetPageState();
}

class _MovableWidgetPageState extends State<MovableWidgetPage> {
  bool _inBody = true;
  final counterKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: !_inBody ? CounterButton(
          key: counterKey,
        ) : null,
        actions: [
          Switch(
            value: _inBody,
            onChanged: (value) {
              setState(() {
                _inBody = value;
              });
            },
          ),
        ],
      ),
      body: _inBody ? CounterButton(
        key: counterKey,
      ) : null,
    );
  }
}
