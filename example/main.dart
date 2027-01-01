import 'package:flutter/widgets.dart';
import 'package:flutter_animated_curve/flutter_animated_curve.dart';

void main() => runApp(WidgetsApp(
      color: const Color(0xFF3F51B5),
      builder: (context, child) => ColoredBox(
        color: const Color(0xFFFFFFFF),
        child: Center(
          child: AnimatedSparkline(
            samples: [0.2, 0.6, 0.4, 0.9, 0.3],
            markers: {3},
            label: 'Weekly activity peaks on Thursday',
          ),
        ),
      ),
    ));
