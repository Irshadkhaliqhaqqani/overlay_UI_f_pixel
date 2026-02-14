import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:desktop_multi_window/desktop_multi_window.dart';
import 'package:flutter/material.dart';
import '../../core/errors/failures.dart';
import '../../domain/repositories/window_repository.dart';

class WindowRepositoryImpl implements WindowRepository {
  @override
  Future<Either<Failure, void>> openOverlayWindow() async {
    try {
      // The 'overlay' string here is sent to main(List<String> args)
      final window = await DesktopMultiWindow.createWindow(
        jsonEncode({'args': 'overlay'}),
      );

      await window.setFrame(const Offset(100, 100) & const Size(800, 600));
      await window.show();

      return const Right(null);
    } catch (e) {
      // If this prints to the snackbar, check if the plugin is registered
      return Left(WindowCreationFailure(e.toString()));
    }
  }
  
}
