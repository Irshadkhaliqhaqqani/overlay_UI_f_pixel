import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/overlay_controller.dart';
import 'overlay_control_bar.dart';
import 'overlay_drop_zone.dart';
import 'overlay_image_preview.dart';

class OverlayBody extends StatelessWidget {
  OverlayBody({super.key});

  final OverlayController controller = Get.find<OverlayController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() => Container(
          // Adding a subtle border helps you see the overlay area
          decoration: BoxDecoration(
            color: Colors.transparent,
            border: controller.showControls.value
                ? Border.all(color: Colors.blue.withOpacity(0.3), width: 1)
                : null,
          ),
          child: Stack(
            children: [
              if (controller.figmaImage.value == null)
                OverlayDropZone() // This should show your "Add" icon
              else
                OverlayImagePreview(), // This shows the design

              if (controller.showControls.value) OverlayControlBar(),
            ],
          ),
        ));
  }
}
