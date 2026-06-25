# keys

A Flutter project to learn about keys in Flutter, built as part of the "Flutter Desde Cero" clean architecture learning path.

## AnimatedSwitcher with ValueKey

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

## Resources

- [Flutter desde Cero: Guía Completa Arquitectura Limpia](https://www.udemy.com/course/flutter-desde-cero-darwin-morocho/) - A comprehensive Flutter course by Darwin Morocho that covers clean architecture principles and modern Flutter development practices. This project is developed as part of this learning course.
