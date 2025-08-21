
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:get/get.dart';

class MyWebModel{


  RxInt ? windowId;

  var keepAlive = InAppWebViewKeepAlive();

  RxString url = "https://m.baidu.com/s?word=".obs;

  InAppWebViewController ? webViewController;

  bool isLoaded = false;

  RxInt loadType = 0.obs ; // 0 未加载 1：加载中 2：加载成功 -1：加载失败

  RxString error = "".obs;



}