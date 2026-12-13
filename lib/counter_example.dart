import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'controllers/counter_controller.dart';

class CounterExample extends StatefulWidget {
  const CounterExample({super.key});

  @override
  State<CounterExample> createState() => _CounterExampleState();
}

class _CounterExampleState extends State<CounterExample> {
  var counterController = Get.put(CounterController());
  @override
  Widget build(BuildContext context) {
    print("Screen Rebuilds after every increment");
    return Scaffold(
      appBar: AppBar(title: Text('Counter Example')),
      body: Center(
        child:  Row(
          children: [
             GetBuilder<CounterController>(
              id: 'counter',
              builder: (controller) {
                print("Counter Rebuilds after every increment");
                return Text(
                    'Counter: ${controller.counter}',
                    style: TextStyle(fontSize: 24),
                );
              }
            ),
             GetBuilder<CounterController>(
              builder: (controller) {
                print("Likes Count Rebuilds after every increment");
                return Text(
                    'Likes: ${controller.likesCount}',
                    style: TextStyle(fontSize: 24),
                );
              }
            ),
            GetBuilder<CounterController>(
              builder: (controller) {
                print("Comments Count Rebuilds after every increment");
                return Text(
                    'Comments: ${controller.commentsCount}',
                    style: TextStyle(fontSize: 24),
                );
              }
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          counterController.isUserAuthenticated.value = !counterController.isUserAuthenticated.value;
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
