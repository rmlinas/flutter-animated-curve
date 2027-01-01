# Flutter Animated Curve

Draw a small gradient sparkline without a charting dependency. The curve
reveals from left to right and respects the system reduced-motion setting.

**License: [MIT](LICENSE).**

This repository is a Flutter package. It is not published to pub.dev
(`publish_to: none`).

## Screenshot

![Flutter Animated Curve example drawing a gradient sparkline](docs/screenshots/flutter-animated-curve.png)

Captured from the example app.

## Requirements

- Flutter with Dart SDK `>=3.3.0 <4.0.0`

## Add the package

Point your app at a local checkout:

```yaml
dependencies:
  flutter:
    sdk: flutter
  flutter_animated_curve:
    path: ../flutter_animated_curve
```

Then use the widget:

```dart
import 'package:flutter_animated_curve/flutter_animated_curve.dart';

AnimatedSparkline(
  samples: [0.2, 0.6, 0.4, 0.9, 0.3],
  markers: {3},
  label: 'Weekly activity peaks on Thursday',
)
```

`example/main.dart` is a complete `main` for an app that already depends on
this package. Copying that file alone is not enough: the app also needs the
path dependency above.

## Check the package

```bash
flutter pub get
flutter analyze
flutter test
```

## Input rules

- `samples` must be finite numbers. Values outside 0–1 are clipped.
- `markers` are zero-based indexes. Out-of-range indexes are ignored.
- Empty input hides the chart.
- One sample draws a single point.
- `label` is the screen-reader name. Supply a meaningful label.
- The parent must be larger than 10 logical pixels on each axis.
- There are no axes, legends, or tooltips.
- Default colors are indigo and teal. Pass `start` and `end` to change them.

## License

MIT. See [LICENSE](LICENSE).
