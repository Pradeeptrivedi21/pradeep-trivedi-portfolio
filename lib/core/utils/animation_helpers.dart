import 'package:flutter/material.dart';

/// Returns true when animations should be skipped (reduced-motion preference).
bool shouldReduceMotion(BuildContext context) =>
    MediaQuery.disableAnimationsOf(context);

/// Returns true when running inside `flutter_test` so infinite `repeat()`
/// tickers do not block `tester.pumpAndSettle()`.
bool isWidgetTestBinding() =>
    WidgetsBinding.instance.runtimeType.toString().contains('TestWidgetsFlutterBinding');
