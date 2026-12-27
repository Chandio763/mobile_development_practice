import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../models/task.dart';

class CreateTaskController extends GetxController {
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  TaskModel? task;
  RxBool isLoading = false.obs;

  File? pickedImage;

  Future<void> pickImage(ImageSource source) async {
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

   Future<bool> createTask(TaskModel task) async {
    //Create Task in cloud firestore
    isLoading.value = true;
    if (FirebaseAuth.instance.currentUser == null) {
      Get.offAllNamed('login');
      return false;
    }
    task.uid = FirebaseAuth.instance.currentUser?.uid;
    try {
      await FirebaseFirestore.instance.collection("tasks").add(task.toMap());
      return true;
    } on FirebaseException catch (e) {
      // Handle Firestore-specific errors using e.code
      Get.snackbar("Error", "Exception occured, ${e.code}");
      return false;
      // Show error to user via SnackBar or state management
    } catch (e) {
      // Handle unexpected non-Firebase errors (e.g., parsing, null check)
      Get.snackbar("Error", "Exception occured, ${e.toString()}");
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> updateTask(TaskModel task) async {
    //Create Task in cloud firestore
    isLoading.value = true;
    try {
      await task.ref!.update(task.toMap());
      // await FirebaseFirestore.instance.collection('tasks').doc(task.ref!.id).update(task.toMap());
      return true;
    } on FirebaseException catch (e) {
      // Handle Firestore-specific errors using e.code
      Get.snackbar("Error", "Exception occured, ${e.code}");
      return false;
      // Show error to user via SnackBar or state management
    } catch (e) {
      // Handle unexpected non-Firebase errors (e.g., parsing, null check)
      Get.snackbar("Error", "Exception occured, ${e.toString()}");
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<String?> uploadImage(File pickedImage) async {
    try {
      isLoading.value = true;
      // Create a storage reference from your app
      final storageRef = FirebaseStorage.instance.ref();

      // Create a reference to 'images/mountains.jpg'
      final imagesRef = storageRef.child(
        "images/${DateTime.now().millisecondsSinceEpoch}.png",
      );
      await imagesRef.putFile(pickedImage);
      return await imagesRef.getDownloadURL();
    } catch (e) {
      Get.snackbar("Error", "Error Uploading image");
      return null;
    } finally {
      isLoading.value = false;
    }
  }
}
