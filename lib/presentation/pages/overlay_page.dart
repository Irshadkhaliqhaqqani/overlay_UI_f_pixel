import 'package:f_pixel/data/repositories/file_repository_impl.dart';
import 'package:f_pixel/domain/usecases/get_figma_image_usecase.dart';
import 'package:f_pixel/domain/usecases/pick_image_usecase.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/overlay_controller.dart';
import '../widgets/overlay_body.dart';

class OverlayPage extends StatelessWidget {
  OverlayPage({Key? key}) : super(key: key);

  // Manual injection is required because the second process is isolated
  final OverlayController controller = Get.put(
    OverlayController(
      PickImageUseCase(FileRepositoryImpl()),
      GetFigmaImageUseCase(FileRepositoryImpl()),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Ensure the Scaffold layer is transparent
      backgroundColor: Colors.transparent,
      body: OverlayBody(),
    );
  }
}
