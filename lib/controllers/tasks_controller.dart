import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

import '../models/task.dart';

class TaskController extends GetxController {
  var tasksList = <TaskModel>[].obs;
  RxBool isLoading = false.obs;

  Future<bool> createTask(TaskModel task) async {
    //Create Task in cloud firestore
    isLoading.value = true;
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

  void deleteTask(TaskModel task) {
    tasksList.remove(task);
  }

  void updateTask(int index, TaskModel task) {
    if (index >= 0 && index < tasksList.length) {
      tasksList[index] = task;
    } else {
      Get.snackbar(
        "Invalid Index",
        "Index $index is out of bounds for tasksList with length ${tasksList.length}",
      );
    }
  }
}
