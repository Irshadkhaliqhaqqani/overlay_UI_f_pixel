import 'package:f_pixel/core/usecases/usecase.dart';
import 'package:f_pixel/domain/usecases/open_overlay_window_usecase.dart';
import 'package:get/get.dart';

class MainController extends GetxController {
  final OpenOverlayWindowUseCase openOverlayWindowUseCase;

  MainController(this.openOverlayWindowUseCase);

  // Observable state
  final isLoading = false.obs;
  final errorMessage = Rx<String?>(null);

  Future<void> openOverlayWindow() async {
    isLoading.value = true;
    errorMessage.value = null;

    final result = await openOverlayWindowUseCase(NoParams());

    result.fold(
      (failure) {
        errorMessage.value = failure.message;
        Get.snackbar(
          'Error',
          failure.message,
          snackPosition: SnackPosition.BOTTOM,
        );
      },
      (_) {
        Get.snackbar(
          'Success',
          'Overlay window opened (multi-window coming soon!)',
          snackPosition: SnackPosition.BOTTOM,
        );
      },
    );

    isLoading.value = false;
  }
}
