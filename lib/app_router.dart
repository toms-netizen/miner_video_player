
import 'package:get/get.dart';

import 'module/root/binding/root_binding.dart';
import 'module/root/view/root_view.dart';
import 'module/video/binding/video_binding.dart';
import 'module/video/view/video_view.dart';
import 'module/webview/binding/my_web_binding.dart';
import 'module/webview/view/my_web_view.dart';
import 'module/welcome/binding/welcome_binding.dart';
import 'module/welcome/view/welcome_view.dart';

class AppRouter {

  static const welcome = '/welcome';
  static const root = '/root';
  static const webview = '/webview';
  static const player = '/player';


  static final routers = [

    GetPage(name: welcome, page:() =>WelcomeView(),binding: WelcomeBinding()),

    GetPage(name: root, page:() =>RootView(),binding: RootBinding()),

    GetPage(name: webview, page:() =>MyWebView(),binding: MyWebBinding()),

    GetPage(name: player, page:() =>VideoView(),binding: VideoBinding()),

  ];




}