import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:persada_test/app/modules/home/views/home_widgets.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  HomeView({super.key});

  final c = Get.put(HomeController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('HomeView'), centerTitle: true),
      body: userLayout(c),
    );
  }
}
