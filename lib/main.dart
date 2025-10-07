import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:star_bucks/routers/app_routes.dart';

void main() {
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
  ));
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Star bucks',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Color(0xFF2F7551)),
        useMaterial3: false,
        brightness: Brightness.light,
        primaryColor: Color(0xFF2F7551),
        appBarTheme: const AppBarTheme(
          elevation: 0,
        ),
      ),
      routeInformationParser: appRouters.routeInformationParser,
      routeInformationProvider: appRouters.routeInformationProvider,
      routerDelegate: appRouters.routerDelegate,
      themeMode: ThemeMode.light,
    );
  }
}
