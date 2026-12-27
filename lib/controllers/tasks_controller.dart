import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

import '../models/task.dart';

class TaskController extends GetxController {
  var tasksList = <TaskModel>[].obs;
  RxBool isDelLoading = false.obs;

 
  Future<bool> deleteTask(DocumentReference ref) async {
    //Create Task in cloud firestore
    isDelLoading.value = true;
    try {
      await ref.delete();
      // await FirebaseFirestore.instance.collection('tasks').doc(ref.id).delete();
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
      isDelLoading.value = false;
    }
  }
}
