import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/constants/app_constants.dart';
import '../controllers/overlay_controller.dart';

class OverlayControlBar extends StatelessWidget {
  OverlayControlBar({super.key});

  final OverlayController controller = Get.find<OverlayController>();

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: Colors.grey.shade200.withOpacity(0.95),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(12),
            topRight: Radius.circular(12),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            const SizedBox(width: 8),
            // Opacity control
            const Text(
              'Opacity:',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            ),
            const SizedBox(width: 8),
            SizedBox(
              width: 100,
              child: Obx(() => Slider(
                    value: controller.opacity.value,
                    min: AppConstants.minOpacity,
                    max: AppConstants.maxOpacity,
                    onChanged: controller.adjustOpacity,
                  )),
            ),
            Obx(() => Text(
                  '${(controller.opacity.value * 100).toInt()}%',
                  style: const TextStyle(fontSize: 12),
                )),

            const Spacer(),
            // Control buttons
            IconButton(
              icon: const Icon(Icons.refresh, size: 18),
              onPressed: controller.resetOverlay,
              tooltip: 'Reset',
            ),
          ],
        ),
      ),
    );
  }
}
