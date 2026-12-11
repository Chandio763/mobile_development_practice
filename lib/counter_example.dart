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
        child: Obx(() {
          return Text(
            'Custom Counter with the help of GetX: ${counterController.counter}',
            style: TextStyle(fontSize: 24),
          );
        }),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          counterController.incrementCounter();
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
