import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:speakup/core/di/di.dart';
import 'package:speakup/core/router/app_router.dart';
import 'package:speakup/domain/repositories/profile_repository.dart';
import 'package:speakup/domain/services/capability_service.dart';

class GuardApp extends StatelessWidget {
  GuardApp({super.key})
      : _router = buildAppRouter(
          profileRepository: getIt<ProfileRepository>(),
          capabilityService: getIt<CapabilityService>(),
        );

  final GoRouter _router;

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Guard Test',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
      routerConfig: _router,
    );
  }
}
