
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';

import '../../../app_router.dart';
import '../controller/root_controller.dart';


class RootView extends GetView<RootController>{

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text('功能调研'),),),
      body: SafeArea(
          child:Container(
            width: double.infinity,
            height: double.infinity,
            child: Column(
              children: [

                OutlinedButton(
                  onPressed: () {
                    Get.toNamed(AppRouter.webview);
                  },
                  child: Text('Webview'),
                ),


                OutlinedButton(
                  onPressed: () {
                    Get.toNamed(AppRouter.player);
                  },
                  child: Text('视频播放器'),
                ),


              ],
            ),
          ),
      ),
    );
  }

}