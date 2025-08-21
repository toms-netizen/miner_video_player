import 'package:get/get.dart';

import '../../../app_router.dart';

class WelcomeController extends GetxController{

  @override
  void onInit() {
    _toNext();
    super.onInit();
  }

  void _toNext() {
    Future.delayed(const Duration(seconds: 3),(){
      Get.offAndToNamed(AppRouter.root);
    });
  }

}