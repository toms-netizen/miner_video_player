
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../controller/my_web_controller.dart';

class MyWebView extends GetView<MyWebController>{

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text('webview'),),),
      body: Expanded(
        child: Stack(
          children: [

            InAppWebView(
              windowId: controller.webModel.windowId?.value,
              keepAlive: controller.webModel.keepAlive,
              initialUrlRequest: URLRequest(
                url: WebUri(
                  controller.webModel.url.value + "你好",
                ),
              ),
              initialSettings: controller.initialSettings,
              onCreateWindow: (
                  webviewController,
                  createWindowRequest,
                  ) async {
                controller.webModel.windowId?.value = createWindowRequest.windowId;
                return true;
              },
              onWebViewCreated: (webviewController) async {
                log("进onWebViewCreated：");
                controller.webModel.webViewController = webviewController;
                controller.webModel.loadType.value = 0;
              },
              onLoadStart: (webviewController, url) {
                log("进onLoadStart：$url");
                controller.webModel.isLoaded = false;
                controller.webModel.loadType.value = 1;
              },
              onLoadStop: (webviewController, url) async {
                log("进onLoadStop：$url");
                controller.webModel.isLoaded = false;
                controller.webModel.loadType.value = 2;
              },
              onLoadError: (webviewController, url, code, msg) {
                log("进onLoadError $code,$msg");
                controller.webModel.loadType.value = -1;
                controller.webModel.error.value = msg;
              },
              onProgressChanged: (webviewController, progress) {
                log("进：$progress");
                if(progress != 100){
                  controller.webModel.loadType.value = 1;
                }
              },
              onTitleChanged: (webviewController, title) {

              },
              shouldOverrideUrlLoading: (
                  webviewController,
                  navigationAction,
                  ) async {
                log("进：shouldOverrideUrlLoading");
                var url = navigationAction.request.url;
                if (url != null &&
                    ![
                      "http",
                      "https",
                      "file",
                      "chrome",
                      "data",
                      "javascript",
                      "about",
                    ].contains(url.scheme)) {
                  if (await canLaunchUrl(url)) {
                    // Launch the App
                    await launchUrl(url);
                    // and cancel the request
                    return NavigationActionPolicy.CANCEL;
                  }
                }
                return NavigationActionPolicy.ALLOW;
              },
              onDownloadStartRequest: (
                  webviewController,
                  url,
                  ) async {
                String path = url.url.path;
                String fileName = path.substring(path.lastIndexOf('/') + 1,);

              },
              onReceivedHttpAuthRequest: (controller, challenge) async {

              },
              onReceivedError: (
                  webviewController,
                  request,
                  error,
                  ) async {

                log("onReceivedError：$error");
                controller.webModel.loadType.value = -1;
                controller.webModel.error.value = error.description;
              },
            ),

            GestureDetector(
              behavior: HitTestBehavior.deferToChild,
              onHorizontalDragUpdate: (details) {
                if (details.delta.dx < -20) {

                }
              },

            ),

          ],
        ),
      ),
    );
  }

}