import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:persada_test/app/modules/login/views/login_widgets.dart';

import '../controllers/login_controller.dart';

class LoginView extends GetView<LoginController> {
  LoginView({super.key});

  final c = Get.put(LoginController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: loginForm(c)));
  }
}
