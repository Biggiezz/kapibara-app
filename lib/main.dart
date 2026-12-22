import 'package:flutter/material.dart';

import 'core/di/injection.dart';
import 'widget/kabibara_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDependencies();
  runApp(const KabibaraApp());
}
