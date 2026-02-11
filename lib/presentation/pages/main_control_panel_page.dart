import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/constants/app_constants.dart';
import '../controllers/main_controller.dart';
import '../widgets/main_control_panel_body.dart';

class MainControlPanelPage extends StatelessWidget {
  MainControlPanelPage({Key? key}) : super(key: key);

  final MainController controller = Get.find<MainController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appTitle),
        elevation: 2,
        backgroundColor: Colors.cyan,
      ),
      body: MainControlPanelBody(),
    );
  }
}
