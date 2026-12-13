import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/state_manager.dart';

import '../controllers/tasks_controller.dart';

class TasksViews extends StatelessWidget {
  const TasksViews({super.key});

  @override
  Widget build(BuildContext context) {
    var tasksController = Get.find<TaskController>();
    return Scaffold(
      appBar: AppBar(title: Text('Tasks')),
      body: SafeArea(
        child: Obx(() {
          if (tasksController.tasksList.isEmpty) {
            return Center(child: Text('No tasks available'));
          } else {
            return ListView.builder(
              itemCount: tasksController.tasksList.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(tasksController.tasksList[index].title),
                  subtitle: Text(tasksController.tasksList[index].description),
                  leading: Checkbox(
                    value: tasksController.tasksList[index].isCompleted,
                    onChanged: (value) {
                      var task = tasksController.tasksList[index];
                      task.isCompleted = !task.isCompleted;
                      task.completedAt = DateTime.now();
                      tasksController.updateTask(
                        index,
                        tasksController.tasksList[index],
                      );
                    },
                  ),
                  trailing: tasksController.tasksList[index].isCompleted
                      ? Text(
                          "${tasksController.tasksList[index].completedAt ?? ''}",
                        )
                      : IconButton(
                          icon: Icon(Icons.delete),
                          onPressed: () {
                            tasksController.deleteTask(
                              tasksController.tasksList[index],
                            );
                          },
                        ),
                );
              },
            );
          }
        }),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.toNamed('/create-task');
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
