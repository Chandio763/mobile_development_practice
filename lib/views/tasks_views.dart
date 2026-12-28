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
        title: Text('${FirebaseAuth.instance.currentUser?.email}'),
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
          stream: FirebaseFirestore.instance
              .collection('tasks')
              .where('uid', isEqualTo: FirebaseAuth.instance.currentUser?.uid)
              .snapshots(),
          builder: (context, asyncSnapshot) {
            if (asyncSnapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            } else if (asyncSnapshot.hasData &&
                asyncSnapshot.data!.docs.isEmpty) {
              return Center(child: Text("No task Added"));
            }
            final List<TaskModel> tasks =
                asyncSnapshot.data?.docs
                    .map(
                      (item) => TaskModel.fromMap(item.data(), item.reference),
                    )
                    .toList() ??
                [];
            return ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(tasks[index].title),
                  subtitle: Text(tasks[index].description),
                  // leading: Checkbox(
                  //   value: tasks[index].isCompleted,
                  //   onChanged: (value) {
                  //     var task = tasks[index];
                  //     task.isCompleted = !task.isCompleted;
                  //     task.completedAt = DateTime.now();
                  //     tasksController.updateTask(
                  //       task
                  //     );
                  //   },
                  // ),
                  leading: CircleAvatar(
                    backgroundImage: tasks[index].imageUrl != null
                        ? Image.network(tasks[index].imageUrl!).image
                        : null,
                    child: tasks[index].imageUrl == null
                        ? Text(tasks[index].title.characters.first)
                        : null,
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      tasks[index].isCompleted
                          ? Text("${tasks[index].completedAt ?? ''}")
                          : IconButton(
                              icon: Icon(Icons.edit),
                              onPressed: () {
                                Get.toNamed(
                                  '/create-task',
                                  arguments: {'task': tasks[index]},
                                );
                              },
                            ),
                      IconButton(
                        onPressed: () {
                          tasksController.deleteTask(tasks[index].ref!);
                        },
                        icon: Icon(Icons.delete),
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Get.toNamed('/create-task');
          throw Exception();
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
