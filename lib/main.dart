import 'package:flutter/material.dart';
import 'core/di/injection.dart';
import 'routes/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(const MfbApp());
}

class MfbApp extends StatefulWidget {
  const MfbApp({super.key});

  @override
  State<MfbApp> createState() => _MfbAppState();
}

class _MfbAppState extends State<MfbApp> {
  late final _router = createRouter();

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'MF Browser',
      debugShowCheckedModeBanner: false,
      routerConfig: _router,
    );
  }
}
