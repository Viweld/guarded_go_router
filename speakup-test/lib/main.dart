import 'package:flutter/material.dart';

import 'package:speakup/app.dart';
import 'package:speakup/core/di/di.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  configureDependencies();
  runApp(GuardApp());
}
