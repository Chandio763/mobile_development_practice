import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pseb_md/counter_example.dart';
import 'package:pseb_md/overlays_demo.dart';
import 'package:pseb_md/second_screen.dart';

import 'bindings/create_task_binding.dart';
import 'bindings/tasks_binding.dart';
import 'views/create_task_view.dart';
import 'views/splash_screen.dart';
import 'views/tasks_views.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      // home: const CounterExample(),
      initialRoute: '/splash',
      getPages: [
        GetPage(name: '/splash', page: () => SplashScreen()),
        GetPage(
          name: '/tasks',
          page: () => const TasksViews(),
          binding: TaskBinding(),
        ),
        GetPage(
          name: '/create-task',
          page: () => const CreateTaskView(),
          binding: CreateTaskBinding(),
        ),
      ],
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  TextEditingController _nameController = TextEditingController();
  TextEditingController _passwordController = TextEditingController();
  bool isAgree = false;
  bool _isPasswordVisible = false;
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  String gender = 'male';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF9F9F9),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: .center,
            children: [
              Text(
                'Welcome Back to Winfinity!',
                style: TextStyle(fontSize: 24.0, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 24.0),
              TextFormField(
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter name';
                  } else if (value.length < 3) {
                    return 'Name must be at least 3 characters long';
                  } else {
                    return null;
                  }
                },
                controller: _nameController,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Color(0xffFFFFFF),
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(5.0),
                  ),
                  // labelText: 'Name',
                  hintText: 'Enter your email',
                  prefixIcon: Icon(Icons.email_outlined),
                ),
              ),
              SizedBox(height: 16.0),
              TextFormField(
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your password';
                  } else if (value.length < 8) {
                    return 'Password must be at least 8 characters long';
                  } else {
                    return null;
                  }
                },
                controller: _passwordController,
                obscureText: !_isPasswordVisible,
                obscuringCharacter: '*',
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Color(0xffFFFFFF),
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(5.0),
                  ),
                  // labelText: 'Password',
                  hintText: 'password',
                  prefixIcon: Icon(Icons.lock_outlined),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isPasswordVisible
                          ? Icons.visibility
                          : Icons.visibility_off,
                      color: Color(0xffC4C4C4),
                    ),
                    onPressed: () {
                      setState(() {
                        _isPasswordVisible = !_isPasswordVisible;
                      });
                    },
                  ),
                ),
              ),
              SizedBox(height: 16.0),

              DropdownMenuFormField(
                decorationBuilder: (context, child) {
                  //Process
                  return InputDecoration(
                    filled: true,
                    fillColor: Color(0xffFFFFFF),
                    border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                    hintText: 'Select Gender',
                    prefixIcon: Icon(Icons.person_outline),
                  );
                },
                dropdownMenuEntries: [
                  DropdownMenuEntry(value: 'male', label: 'Male'),
                  DropdownMenuEntry(value: 'female', label: 'Female'),
                ],
              ),

              RadioGroup<String>(
                groupValue: gender,
                onChanged: (value) {
                  // Handle radio button selection
                  setState(() {
                    gender = value!;
                  });
                },
                child: Row(
                  children: [
                    Radio<String>(
                      value: 'male',
                      groupValue: gender,
                      onChanged: (value) {
                        // Handle radio button selection
                      },
                    ),
                    Text('Male'),
                    SizedBox(width: 16.0),
                    Radio<String>(
                      value: 'female',
                      groupValue: gender,
                      onChanged: (value) {
                        // Handle radio button selection
                      },
                    ),
                    Text('Female'),
                  ],
                ),
              ),
              SizedBox(height: 16.0),
              Row(
                children: [
                  Checkbox(
                    value: isAgree,
                    onChanged: (value) {
                      setState(() {
                        isAgree = value!;
                      });
                    },
                  ),
                  Text('I agree to the terms and conditions'),
                ],
              ),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xffECAE41),
                  fixedSize: Size(301, 66), // Set the width to fill the parent
                ),
                onPressed: () {
                  // Handle login logic here
                  if (_formKey.currentState!.validate()) {
                    // If the form is valid, display a snackbar. In a real app, you'd often call a server or save the information in a database.
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SecondScreen()),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Invalid Data'),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Sign In',
                      style: TextStyle(
                        fontSize: 16.0,
                        fontWeight: FontWeight.bold,
                        color: Color(0xff2C2C2C),
                      ),
                    ),
                    SizedBox(width: 8.0),
                    Icon(
                      Icons.arrow_forward,
                      size: 24.0,
                      color: Color(0xff2C2C2C),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
