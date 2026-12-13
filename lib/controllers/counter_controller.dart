import 'package:get/get.dart';

class CounterController extends GetxController {


  RxBool isUserAuthenticated = false.obs;


  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    counter = 5;

    ever(isUserAuthenticated, (value){
      print("User Authenticated: $value");
    });
  }

  @override
  onReady() {
    super.onReady();
    print("onReady called");
  }

  @override
  onClose() {
    counter =0;
    likesCount = 0;
    commentsCount = 0;
  }

  var counter = 0;

  var likesCount = 0;

  var commentsCount = 0;

  void incrementCounter() {
    counter++;
    update(['counter']);
  }

  void incrementLikesCount() {
    likesCount++;
    update();
  }

  void incrementCommentsCount() {
    commentsCount++;
    update();
  }
}
