import 'dart:io';

import 'package:f_pixel/domain/usecases/get_figma_image_usecase.dart';
import 'package:get/get.dart';
import 'package:window_manager/window_manager.dart';
import '../../core/constants/app_constants.dart';
import '../../core/usecases/usecase.dart';
import '../../domain/entities/figma_image.dart';
import '../../domain/usecases/pick_image_usecase.dart';

class OverlayController extends GetxController {
  final PickImageUseCase pickImageUseCase;
  final GetFigmaImageUseCase getFigmaImageUseCase;

  OverlayController(this.pickImageUseCase, this.getFigmaImageUseCase);

  // Observable state
  final opacity = AppConstants.defaultOpacity.obs;
  final figmaImage = Rx<FigmaImage?>(null);
  final isLoading = false.obs;
  final showControls = true.obs;
  final errorMessage = Rx<String?>(null);
  final isClickThrough = false.obs;

  // Actions
  void adjustOpacity(double value) {
    opacity.value = value;
  }

  // void toggleClickThrough() async {
  //   isClickThrough.value = !isClickThrough.value;
  //   // Ignore mouse events so you can click the emulator behind it
  //   await windowManager.setIgnoreMouseEvents(isClickThrough.value);
  // }

  void toggleControls() {
    showControls.value = !showControls.value;
  }

  Future<void> pickFigmaImage() async {
    isLoading.value = true;
    errorMessage.value = null;

    final result = await pickImageUseCase(NoParams());

    result.fold(
      (failure) {
        errorMessage.value = failure.message;
        Get.snackbar(
          'Error',
          failure.message,
          snackPosition: SnackPosition.BOTTOM,
        );
      },
      (image) {
        figmaImage.value = image;
      },
    );

    isLoading.value = false;
  }

  void resetOverlay() {
    figmaImage.value = null;
    opacity.value = AppConstants.defaultOpacity;
  }

  void loadDroppedImage(String path) {
    isLoading.value = true;
    final name = path.split(Platform.pathSeparator).last;

    // Updating this value tells Obx to switch from DropZone to ImagePreview
    figmaImage.value = FigmaImage(
      path: path,
      fileName: name,
      loadedAt: DateTime.now(),
      isNetworkImage: false,
    );
    isLoading.value = false;
  }

  Future<void> loadFromFigma(String url, String token) async {
    isLoading.value = true;

    final result = await getFigmaImageUseCase(
        GetFigmaImageParams(fileUrl: url, apiToken: token));

    result.fold(
      (failure) => Get.snackbar('Error', failure.message),
      (image) => figmaImage.value = image,
    );

    isLoading.value = false;
  }
}
