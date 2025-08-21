
import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';

import '../controller/video_controller.dart';

class VideoView extends GetView<VideoController>{

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text('chewie 播放器'),),),
      body: Obx((){
        return Stack(
          children: [

            // Text(controller.isInit.value.toString()),

            Visibility(
              visible: !controller.isInit.value,
                child: Center(
                  child: CircularProgressIndicator(

                  ),
                )
            ),

            Center(
              child:
              // controller.videoPlayerController.value.isInitialized
              controller.isInit.value
                  ?
              AspectRatio(
                aspectRatio: controller.videoPlayerController.value.aspectRatio,
                // child: VideoPlayer(_controller),
                child: Chewie(
                  controller: controller.chewieController,
                ),
              )
                  : Container(),
            ),

          ],
        );
      }),
    );
  }

}