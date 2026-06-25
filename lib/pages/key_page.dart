import 'package:flutter/material.dart';

class KeyPage extends StatefulWidget {
  const KeyPage({super.key});

  @override
  State<KeyPage> createState() => _KeyPageState();
}

class _KeyPageState extends State<KeyPage> {
  /// ///////////////////////////////////////////////////////////////////////////
  ///                                      LOCAL KEYS (LocalKey)
  ///                              ValueKey      ObjectKey       UniqueKey
  /// ///////////////////////////////////////////////////////////////////////////
  ///
  /// differentiate widgets |
  /// of the same type      |        ✅             ✅             ✅
  /// ///////////////////////////////////////////////////////////////////////////
  /// compatible with       |
  /// widget testing        |        ✅             👀             ❌
  /// ///////////////////////////////////////////////////////////////////////////
  /// preserves the         |
  /// widget state          |        ✅             ✅             ❌
  /// ///////////////////////////////////////////////////////////////////////////
  ///
  ///
  /// ///////////////////////////////////////////////////////////////////////////
  /// GLOBAL KEYS GlobalKey  (  GlobalObjectKey,  LazyGlobalObjectKey )
  /// ///////////////////////////////////////////////////////////////////////////
  /// Preserves the widget state, NOT friendly with testing, allows to access
  /// the widget context and the widget state (StatefulWidget), exposes the
  /// widget, could be used as a global variable (you should be careful!)
  /// ///////////////////////////////////////////////////////////////////////////

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
    );
  }
}
