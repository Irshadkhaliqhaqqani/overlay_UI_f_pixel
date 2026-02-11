import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:window_manager/window_manager.dart';

import 'core/constants/app_constants.dart';
import 'presentation/pages/main_control_panel_page.dart';
import 'presentation/pages/overlay_page.dart';
import 'core/utils/dependency_injection.dart';

void main(List<String> args) async {
  WidgetsFlutterBinding.ensureInitialized();

  // Check for the multi-window internal flag
  if (args.firstOrNull == 'multi_window') {
    final Map<String, dynamic> data = jsonDecode(args[2]);

    if (data['args'] == 'overlay') {
      DependencyInjection.init();

      await windowManager.ensureInitialized();
      windowManager.waitUntilReadyToShow(null, () async {
        await windowManager.setAsFrameless(); // Removes the title bar
        await windowManager
            .setAlwaysOnTop(true); // Keeps it on top of other apps
        await windowManager
            .setBackgroundColor(Colors.transparent); // Fixes white screen
        await windowManager.show();
      });

      runApp(const OverlayApp());
      return;
    }
  }

  // Standard Startup for Main Window
  DependencyInjection.init();
  await _initializeMainWindow();
  runApp(const MainApp());
}

Future<void> _initializeMainWindow() async {
  await windowManager.ensureInitialized();

  const windowOptions = WindowOptions(
    size: AppConstants.mainWindowSize,
    center: true,
    backgroundColor: Colors.white,
    title: AppConstants.appTitle,
  );

  windowManager.waitUntilReadyToShow(windowOptions, () async {
    await windowManager.show();
    await windowManager.focus();
  });
}

// ============================================
// MAIN APP
// ============================================

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: AppConstants.appTitle,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: MainControlPanelPage(),
    );
  }
}

// ============================================
// OVERLAY APP
// ============================================

class OverlayApp extends StatelessWidget {
  const OverlayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Overlay',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        // Critical: The app itself must have a transparent background
        scaffoldBackgroundColor: Colors.transparent,
      ),
      home: OverlayPage(),
    );
  }
}
