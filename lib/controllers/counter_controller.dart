import 'package:get/get.dart';

class CounterController extends GetxController{

  var counter = 0;

  var likesCount = 0;

  var commentsCount = 0;

  void incrementCounter(){
    counter++;
    update(['counter']);
  }

  void incrementLikesCount(){
    likesCount++;
    update();
  }

  void incrementCommentsCount(){
    commentsCount++;
    update();
  }


}