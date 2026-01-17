
import 'package:get/get.dart';

import '../controller/playListController.dart';


class PlayListBinding implements Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies

    Get.put(PlayListController(),);
  }

}