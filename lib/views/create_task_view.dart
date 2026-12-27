import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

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
                GetBuilder<CreateTaskController>(
                  id: 'image',
                  builder: (controller) {
                    return CircleAvatar(
                      radius: 50,
                      backgroundImage: createController.pickedImage != null
                          ? Image.file(createController.pickedImage!).image
                          : null,
                    );
                  },
                ),
                TextButton(
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      builder: (context) {
                        return SizedBox(
                          height: 300,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              children: [
                                Text("Pick Image from"),
                                ListTile(
                                  onTap: () {
                                    createController.pickImage(
                                      ImageSource.camera,
                                    );
                                  },
                                  leading: Icon(Icons.camera),
                                  title: Text("Camera"),
                                ),
                                ListTile(
                                  onTap: () {
                                    createController.pickImage(
                                      ImageSource.gallery,
                                    );
                                  },
                                  leading: Icon(Icons.image),
                                  title: Text("Gallery"),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                  child: Text('Pick Image'),
                ),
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
                              if (createController.pickedImage != null) {
                                String? url = await Get.find<TaskController>()
                                    .uploadImage(createController.pickedImage!);
                                if (url != null) {
                                  // Process data.
                                  if (createController.task != null) {
                                    createController.task!.title =
                                        createController.titleController.text;
                                    createController.task!.description =
                                        createController
                                            .descriptionController
                                            .text;
                                    createController.task!.imageUrl = url;
                                    bool success =
                                        await Get.find<TaskController>()
                                            .updateTask(createController.task!);
                                    if (success) {
                                      Get.back();
                                    }
                                  } else {
                                    var task = TaskModel(
                                      title:
                                          createController.titleController.text,
                                      description: createController
                                          .descriptionController
                                          .text,
                                      imageUrl : url
                                    );
                                    bool success =
                                        await Get.find<TaskController>()
                                            .createTask(task);
                                    if (success) {
                                      Get.back();
                                    }
                                  }
                                } else {
                                  return;
                                }
                              }else{
                                Get.snackbar("No Image selected", "Please pick an image");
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
