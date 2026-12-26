import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Text controllers
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  // Form keys
  final loginFormKey = GlobalKey<FormState>();
  final signupFormKey = GlobalKey<FormState>();
  final forgotPasswordFormKey = GlobalKey<FormState>();

  // Reactive state
  final isLoading = false.obs;
  final isPasswordHidden = true.obs;
  final isConfirmPasswordHidden = true.obs;

  User? get currentUser => _auth.currentUser;
  bool get isLoggedIn => _auth.currentUser != null;

  void togglePasswordVisibility() =>
      isPasswordHidden.value = !isPasswordHidden.value;

  void toggleConfirmPasswordVisibility() =>
      isConfirmPasswordHidden.value = !isConfirmPasswordHidden.value;

  // ---------- Validators ----------
  String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) return 'Please enter your name';
    if (value.trim().length < 3) return 'Name must be at least 3 characters';
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) return 'Please enter your email';
    if (!GetUtils.isEmail(value.trim())) return 'Please enter a valid email';
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Please enter your password';
    if (value.length < 6) return 'Password must be at least 6 characters';
    return null;
  }

  String? validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) return 'Please confirm your password';
    if (value != passwordController.text) return 'Passwords do not match';
    return null;
  }

  void goToSignup() {
    _clearFields();
    Get.offNamed('/signup');
  }

  void goToLogin() {
    _clearFields();
    Get.offNamed('/login');
  }

  // ---------- Helpers ----------
  void _clearFields() {
    nameController.clear();
    emailController.clear();
    passwordController.clear();
    confirmPasswordController.clear();
    isPasswordHidden.value = true;
    isConfirmPasswordHidden.value = true;
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }

  Future<bool> signup() async {
    try {
      isLoading.value = true;
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );
      // isLoading.value = false;
      return true;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        Get.snackbar('Weak Password', 'The password provided is too weak.');
      } else if (e.code == 'email-already-in-use') {
        Get.snackbar(
          'Email Already In Use',
          'The account already exists for that email.',
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'An error occurred while signing up. ${e.toString()}',
      );
    } finally {
      isLoading.value = false;
    }
    return false;
  }

  Future<bool> login() async {
    try {
      isLoading.value = true;
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );
      return true;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        Get.snackbar('User Not Found', 'No user found for that email.');
      } else if (e.code == 'invalid-credential') {
        print(e.code);
        Get.snackbar(
          'Invalid Credentials',
          'The email or password you entered is incorrect.',
        );
      }else{
        Get.snackbar(
          'Error',
          'An error occurred while logging in. ${e.toString()}',
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'An error occurred while logging in. ${e.toString()}',
      );
    } finally {
      isLoading.value = false;
    }
    return false;
  }

  Future<bool> sendForgotPasswordEmail(String email) async {
    try {
      isLoading.value = true;
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
      return true;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        Get.snackbar('User Not Found', 'No user found for that email.');
      } else if (e.code == 'invalid-email') {
        Get.snackbar('Invalid Email', 'Please enter a valid email.');
      } else if (e.code == 'too-many-requests') {
        Get.snackbar(
          'Too Many Requests',
          'Please wait a while before trying again.',
        );
      } else {
        Get.snackbar(
          'Error',
          'Could not send the reset email. ${e.message ?? e.code}',
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Could not send the reset email. ${e.toString()}',
      );
    } finally {
      isLoading.value = false;
    }
    return false;
  }
}
