
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:get/get.dart';

import '../model/my_web_model.dart';

class MyWebController extends GetxController{

  late MyWebModel webModel ;
  var initialSettings = InAppWebViewSettings();

  @override
  void onInit() {
    webModel = MyWebModel();
    super.onInit();
  }



}