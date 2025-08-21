
import 'package:get/get.dart';

import '../controller/my_web_controller.dart';

class MyWebBinding extends Bindings{
  @override
  void dependencies() {
    Get.put(MyWebController());
  }

}