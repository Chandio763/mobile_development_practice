import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../models/task.dart';

class CreateTaskController extends GetxController {
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  TaskModel? task;

  File? pickedImage;

  pickImage(ImageSource source) async {
    final picker = ImagePicker();
    // Pick an image.
    final XFile? image = await picker.pickImage(source: source);
    // Capture a photo.
    if (image != null) {
      pickedImage = File(image.path);
      update(['image']);
      Get.back();
    }
  }

  @override
  onInit() {
    super.onInit();
    if (Get.arguments != null && Get.arguments is Map<String, dynamic>) {
      var args = Get.arguments as Map<String, dynamic>;
      task = args['task'] as TaskModel?;
      if (task != null) {
        titleController.text = task!.title;
        descriptionController.text = task!.description;
      }
    }
  }

  
}
