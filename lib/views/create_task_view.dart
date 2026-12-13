import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/tasks_controller.dart';
import '../models/task.dart';

class CreateTaskView extends StatelessWidget {
  const CreateTaskView({super.key});

  @override
  Widget build(BuildContext context) {
    GlobalKey<FormState> _formKey = GlobalKey<FormState>();
    TextEditingController _titleController = TextEditingController();
    TextEditingController _descriptionController = TextEditingController();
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
                  controller: _titleController,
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
                  controller: _descriptionController,
                  decoration: InputDecoration(labelText: 'Description'),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      // Process data.
                      var tasksController = Get.find<TaskController>();
                      tasksController.createTask(TaskModel(
                        title: _titleController.text,
                        description: _descriptionController.text,
                      ));
                      Get.back();
                    }
                  },
                  child: Text('Submit'), 
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
