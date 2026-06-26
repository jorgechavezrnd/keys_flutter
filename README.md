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

## Resources

- [Flutter desde Cero: Guía Completa Arquitectura Limpia](https://www.udemy.com/course/flutter-desde-cero-darwin-morocho/) - A comprehensive Flutter course by Darwin Morocho that covers clean architecture principles and modern Flutter development practices. This project is developed as part of this learning course.
