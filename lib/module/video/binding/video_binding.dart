import 'package:get/get.dart';

import '../controller/video_controller.dart';

class VideoBinding extends Bindings{
  @override
  void dependencies() {
    Get.put(VideoController());
  }

}