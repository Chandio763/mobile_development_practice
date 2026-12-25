import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/task.dart';

class CreateTaskController extends GetxController {
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  TaskModel? task;
  int? index;

  @override
  onInit() {
    super.onInit();
    if (Get.arguments != null && Get.arguments is Map<String, dynamic>) {
      var args = Get.arguments as Map<String, dynamic>;
      task = args['task'] as TaskModel?;
      index = args['index'] as int?;
      if (task != null) {
        titleController.text = task!.title;
        descriptionController.text = task!.description;
      }
    }
  }
}
