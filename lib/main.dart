import 'dart:ui';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pseb_md/controllers/tasks_controller.dart';
import 'package:pseb_md/counter_example.dart';
import 'package:pseb_md/overlays_demo.dart';
import 'package:pseb_md/second_screen.dart';

import 'bindings/auth_binding.dart';
import 'bindings/create_task_binding.dart';
import 'controllers/auth_controller.dart';
import 'firebase_options.dart';
import 'bindings/tasks_binding.dart';
import 'services/push_notification_service.dart';
import 'views/create_task_view.dart';
import 'views/forgot_password_view.dart';
import 'views/login_view.dart';
import 'views/signup_view.dart';
import 'views/splash_screen.dart';
import 'views/tasks_views.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    name: 'pseb_md',
    options: DefaultFirebaseOptions.currentPlatform);
  Get.put<NotificationService>(NotificationService()).initialize();

  // Pass all uncaught "fatal" errors from the framework to Crashlytics
  FlutterError.onError = (errorDetails) {
      FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
    };
  // Pass all uncaught asynchronous errors that aren't handled by the Flutter framework to Crashlytics
    PlatformDispatcher.instance.onError = (error, stack) {
      FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
      return true;
    };
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.

  @override
  Widget build(BuildContext context) {
    Get.put<AuthController>(AuthController(), permanent: true);
    return GetMaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: StreamBuilder(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, asyncSnapshot) {
         if(asyncSnapshot.connectionState == ConnectionState.waiting){
          return SplashScreen();
         }else if(asyncSnapshot.hasData && asyncSnapshot.data !=null){
          Get.put(TaskController());
          return TasksViews();
         }else{
          return LoginView();
         }
        }
      ),
      // initialRoute: initialRoute,
      initialBinding: AuthBinding(),
      getPages: [
        GetPage(name: '/splash', page: () => SplashScreen()),
        GetPage(name: '/login', page: () => const LoginView()),
        GetPage(name: '/signup', page: () => const SignupView()),
        GetPage(
          name: '/forgot-password',
          page: () => const ForgotPasswordView(),
        ),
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
