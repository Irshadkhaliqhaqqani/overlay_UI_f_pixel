import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/constants/app_constants.dart';
import '../controllers/main_controller.dart';

class MainControlPanelBody extends StatelessWidget {
  MainControlPanelBody({super.key});

  final MainController controller = Get.find<MainController>();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.layers,
            size: 100,
            color: Colors.blue,
          ),
          const SizedBox(height: 30),
          const Text(
            AppConstants.appName,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          const Text(
            AppConstants.appSubtitle,
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(height: 50),
          Obx(() => ElevatedButton.icon(
                onPressed: controller.isLoading.value
                    ? null
                    : controller.openOverlayWindow,
                icon: controller.isLoading.value
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.open_in_new),
                label: Text(
                  controller.isLoading.value
                      ? 'Opening...'
                      : 'Open Overlay Window',
                ),
                style: ElevatedButton.styleFrom(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                  textStyle: const TextStyle(fontSize: 18),
                ),
              )),
          const SizedBox(height: 20),
          const Text(
            AppConstants.overlayInstruction,
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
