import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/create_task_controller.dart';
import '../controllers/tasks_controller.dart';
import '../models/task.dart';

class CreateTaskView extends StatelessWidget {
  const CreateTaskView({super.key});

  @override
  Widget build(BuildContext context) {
    GlobalKey<FormState> _formKey = GlobalKey<FormState>();
    var createController = Get.find<CreateTaskController>();
    return Scaffold(
      appBar: AppBar(title: Text('Create Task')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a title';
                    } else if (value.length < 4) {
                      return 'Title must be at least 4 characters long';
                    }
                    return null;
                  },
                  controller: createController.titleController,
                  decoration: InputDecoration(labelText: 'Title'),
                ),
                TextFormField(
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a description';
                    } else if (value.length < 10) {
                      return 'Description must be at least 10 characters long';
                    }
                    return null;
                  },
                  controller: createController.descriptionController,
                  decoration: InputDecoration(labelText: 'Description'),
                ),
                Obx(() {
                  return ElevatedButton(
                    onPressed: Get.find<TaskController>().isLoading.value
                        ? null
                        : () async {
                            if (_formKey.currentState!.validate()) {
                              // Process data.
                              if (createController.task != null) {
                                createController.task!.title =
                                    createController.titleController.text;
                                createController.task!.description =
                                    createController.descriptionController.text;
                                bool success = await Get.find<TaskController>()
                                    .updateTask(createController.task!);
                                if (success) {
                                  Get.back();
                                }
                              } else {
                                var task = TaskModel(
                                  title: createController.titleController.text,
                                  description: createController
                                      .descriptionController
                                      .text,
                                );
                                bool success = await Get.find<TaskController>()
                                    .createTask(task);
                                if (success) {
                                  Get.back();
                                }
                              }
                            }
                          },
                    child: Get.find<TaskController>().isLoading.value
                        ? CircularProgressIndicator()
                        : Text('Submit'),
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
