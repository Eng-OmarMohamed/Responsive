import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import ' screen/basicScreen.dart';
import 'package:device_preview/device_preview.dart';

void main() => runApp(
  DevicePreview(
    enabled: !kReleaseMode,
    builder: (context) => ResponsiveHome(), // Wrap your app
  ),
);

