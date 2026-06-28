# keys

A Flutter project to learn about keys in Flutter, built as part of the "Flutter Desde Cero" clean architecture learning path.

## Overview of Keys in Flutter

### LOCAL KEYS (LocalKey)

|  | ValueKey | ObjectKey | UniqueKey |
|---|:---:|:---:|:---:|
| differentiate widgets of the same type | ✅ | ✅ | ✅ |
| compatible with widget testing | ✅ | 👀 | ❌ |
| preserves the widget state | ✅ | ✅ | ❌ |

### GLOBAL KEYS (GlobalKey, GlobalObjectKey, LazyGlobalObjectKey)

- **Preserves the widget state**: Unlike some local keys, global keys maintain widget state across tree rebuilds
- **NOT friendly with testing**: Global keys expose widget internals and should be avoided in tests
- **Allows access to widget context and state**: You can access the `BuildContext` and the state of a `StatefulWidget`
- **Exposes the widget**: Global keys provide direct access to widgets, which can be used as global variables (use with caution!)

<details>
<summary><strong>AnimatedSwitcher with ValueKey</strong></summary>

This example uses a `ValueKey` with an `AnimatedSwitcher` to trigger animation when the widget content changes. The `ValueKey` is necessary because `AnimatedSwitcher` compares keys to determine if the child widget has changed. Without a unique key for each different value, `AnimatedSwitcher` would not detect the change and would not animate.

```dart
child: Text(
  _counter.toString(),
  key: ValueKey(
    _counter
  ),
  style: const TextStyle(
    fontSize: 25,
  ),
),
```

When `_counter` changes, the `ValueKey` changes as well, signaling to `AnimatedSwitcher` that this is a new widget, triggering the transition animation.

</details>

<details>
<summary><strong>Preserving Widget State with Keys</strong></summary>

This example demonstrates how `Key` is an abstract class with a Factory Constructor that returns a `ValueKey`. We use keys to preserve the state of widgets in a list.

In `list_keys_page.dart`, we have multiple `CounterButton` widgets, each with a unique key to ensure their individual states are preserved:

```dart
const CounterButton(
  key: Key('counter1'),
),
const CounterButton(
  key: Key('counter2'),
),
```

The `CounterButton` is a `StatefulWidget` that maintains a counter state:

```dart
class _CounterButtonState extends State<CounterButton> {
  int _counter = 0;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () {
        setState(() {
          _counter++;
        });
      },
      child: Text(
        _counter.toString(),
        style: const TextStyle(
          fontSize: 35,
        ),
      ),
    );
  }
}
```

By assigning unique keys to each `CounterButton`, Flutter can properly identify and preserve the state of each widget independently. Without keys, widgets might lose their state when the widget tree is rebuilt.

</details>

<details>
<summary><strong>Reorderable List with ValueKey</strong></summary>

This example demonstrates using `ValueKey` with `ReorderableListView.builder` to maintain the correct state of list items when they are reordered. The `ValueKey` is essential here because it ensures that each list item retains its identity during reordering operations.

In `numbers_page.dart`, we generate a list of 100 numbers and make them reorderable:

```dart
ReorderableListView.builder(
  onReorderItem: (oldIndex, newIndex) {
    _numbers.insert(
      newIndex,
      _numbers.removeAt(oldIndex),
    );
  },
  itemBuilder: (_, index) {
    final value = _numbers[index];

    return ListTile(
      key: ValueKey(value),
      title: Text(
        '$value',
        style: const TextStyle(
          fontSize: 30,
        ),
      ),
    );
  },
  itemCount: _numbers.length,
)
```

The `ValueKey(value)` is crucial because when items are reordered, Flutter uses the key to track which item corresponds to which data. Without the key, Flutter might incorrectly associate the widget state with a different item in the list, causing state inconsistencies and visual bugs during reordering.

</details>

<details>
<summary><strong>Moving Widgets with GlobalKey</strong></summary>

This example demonstrates using `GlobalKey` to preserve the widget state when a widget is moved between different locations in the widget tree. Unlike local keys, `GlobalKey` allows access to a widget's state from anywhere in the application.

In `movable_widget_page.dart`, we have a `CounterButton` that can be moved between the body and the app bar using a `GlobalKey`:

```dart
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
```

The `GlobalKey` ensures that the `CounterButton`'s state (the counter value) is preserved even when the widget moves from the body to the app bar title or vice versa. Without the `GlobalKey`, the widget state would be lost during the relocation because Flutter would consider it a different widget instance.

</details>

<details>
<summary><strong>Preserving Scroll Position with GlobalKey and OrientationBuilder</strong></summary>

This example demonstrates using `GlobalKey` inside an `OrientationBuilder` to preserve a `ListView` state when the layout changes between portrait and landscape.

In `list_page.dart`, the same `ListView.builder` (with the same `GlobalKey`) is reused in different widget structures depending on the current orientation:

```dart
class _ListPageState extends State<ListPage> {
  final listKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: OrientationBuilder(
        builder: (_, orientation) {
          final listView = ListView.builder(
            key: listKey,
            itemBuilder: (_, index) {
              return ListTile(
                title: Text('$index'),
              );
            },
            itemCount: 1000,
          );

          if (orientation == Orientation.portrait) {
            return Column(
              children: [
                const Text('PORTRAIT'),
                Expanded(
                  child: listView,
                ),
              ],
            );
          }

          return Row(
            children: [
              const Expanded(child: Text('LANDSCAPE')),
              Expanded(
                child: listView,
              ),
            ],
          );
        },
      ),
    );
  }
}
```

When the orientation changes, the parent layout changes from `Column` to `Row`, but the list keeps its identity thanks to the `GlobalKey`. This helps preserve internal state (such as scroll position) across these structural UI changes.

</details>

<details>
<summary><strong>Controlling Widget State and Drawer with GlobalKey</strong></summary>

This example extends the `GlobalKey` usage by adding two practical capabilities:

- Calling a method from a child `StatefulWidget` state to reset the counter
- Opening a `Scaffold` drawer from a custom leading button in the `AppBar`

In `counter_button.dart`, the state class is exposed and includes a `reset()` method:

```dart
class CounterButton extends StatefulWidget {
  const CounterButton({super.key});

  @override
  State<CounterButton> createState() => CounterButtonState();
}

class CounterButtonState extends State<CounterButton> {
  int _counter = 0;

  void reset() {
    setState(() {
      _counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () {
        setState(() {
          _counter++;
        });
      },
      child: Text(
        _counter.toString(),
        style: const TextStyle(
          fontSize: 35,
        ),
      ),
    );
  }
}
```

In `movable_widget_page.dart`, we use typed global keys to access both the counter state and the scaffold state:

```dart
class _MovableWidgetPageState extends State<MovableWidgetPage> {
  bool _inBody = true;
  final counterKey = GlobalKey<CounterButtonState>();
  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      drawer: const Drawer(),
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            scaffoldKey.currentState?.openDrawer();
          },
          icon: const Icon(
            Icons.menu,
            color: Colors.black,
          ),
        ),
        backgroundColor: Colors.white,
        title: !_inBody ? CounterButton(
          key: counterKey,
        ) : null,
        actions: [
          TextButton(
            onPressed: () {
              counterKey.currentState?.reset();
            },
            child: const Text('reset'),
          ),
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
```

Using `GlobalKey<CounterButtonState>` allows calling `reset()` from the parent, while `GlobalKey<ScaffoldState>` gives direct control over the scaffold to open the drawer from the custom leading button.

</details>

## Resources

- [Flutter desde Cero: Guía Completa Arquitectura Limpia](https://www.udemy.com/course/flutter-desde-cero-darwin-morocho/) - A comprehensive Flutter course by Darwin Morocho that covers clean architecture principles and modern Flutter development practices. This project is developed as part of this learning course.
