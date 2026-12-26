import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/state_manager.dart';
import 'package:pseb_md/models/task.dart';

import '../controllers/tasks_controller.dart';

class TasksViews extends StatelessWidget {
  const TasksViews({super.key});

  @override
  Widget build(BuildContext context) {
    var tasksController = Get.find<TaskController>();
    return Scaffold(
      appBar: AppBar(
        title: Text('Tasks'),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: () {
              FirebaseAuth.instance.signOut();
            },
          ),
        ],
      ),
      body: SafeArea(
        child: StreamBuilder(
          stream: FirebaseFirestore.instance.collection('tasks').snapshots(),
          builder: (context, asyncSnapshot) {
            if (asyncSnapshot.connectionState == ConnectionState.waiting) {
              return CircularProgressIndicator();
            }
            final List<TaskModel> tasks =
                asyncSnapshot.data?.docs
                    .map((item) => TaskModel.fromMap(item.data()))
                    .toList() ??
                [];
            return ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(tasks[index].title),
                  subtitle: Text(tasks[index].description),
                  leading: Checkbox(
                    value: tasks[index].isCompleted,
                    onChanged: (value) {
                      // var task = tasks[index];
                      // task.isCompleted = !task.isCompleted;
                      // task.completedAt = DateTime.now();
                      // tasksController.updateTask(
                      //   index,
                      //   tasksController.tasksList[index],
                      // );
                    },
                  ),
                  trailing: tasks[index].isCompleted
                      ? Text("${tasks[index].completedAt ?? ''}")
                      : IconButton(
                          icon: Icon(Icons.edit),
                          onPressed: () {
                            Get.toNamed(
                              '/create-task',
                              arguments: {
                                'task': tasksController.tasksList[index],
                                'index': index,
                              },
                            );
                          },
                        ),
                );
              },
            );
          },
        ),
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
