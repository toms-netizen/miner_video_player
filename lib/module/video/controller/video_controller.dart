import 'package:chewie/chewie.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

class VideoController extends GetxController {

  late VideoPlayerController videoPlayerController;
  late ChewieController chewieController;

  RxBool isInit = false.obs ;

  @override
  void onInit() {
    _initController();
    super.onInit();
  }

  void _initController() async {
    videoPlayerController = VideoPlayerController.networkUrl(
      Uri.parse(
        'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
      ),
    );
    await videoPlayerController.initialize().then((_) {
      chewieController = ChewieController(
        videoPlayerController: videoPlayerController,
        aspectRatio: 5 / 3, //屏幕高宽比
        autoPlay: true, //是否自动播放
        looping: false, //是否循环播放
        //fullScreenByDefault:false, //默认情况下全屏
        //isLive:true, //视频长度替换成live字样
      );
      isInit.value = true ;
    });
  }
}
