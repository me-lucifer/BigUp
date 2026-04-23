/// BigUp V3 — Recruiter App Entry Point
/// Initializes providers and launches the app.
library;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared/shared.dart';
import 'di/service_locator.dart';
import 'core/routing/app_router.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const BigUpRecruiterApp());
}

class BigUpRecruiterApp extends StatelessWidget {
  const BigUpRecruiterApp({super.key});

  @override
  Widget build(BuildContext context) {
    final router = createRecruiterRouter();

    return MultiProvider(
      providers: appProviders,
      child: MaterialApp.router(
        title: 'BigUp — Recruiter',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        routerConfig: router,
      ),
    );
  }
}
