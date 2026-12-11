import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/di/service_locator.dart';
import '../features/onboarding/presentation/controllers/usage_notice_controller.dart';
import 'router/app_router.dart';
import 'theme/app_theme.dart';

class CuidarMedApp extends StatelessWidget {
  const CuidarMedApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => getIt<UsageNoticeController>(),
        ),
      ],
      child: MaterialApp.router(
        title: 'CuidarMed',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        routerConfig: appRouter,
      ),
    );
  }
}
