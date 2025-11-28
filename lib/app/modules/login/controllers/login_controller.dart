import 'package:get/get.dart';

class LoginController extends GetxController {
  final username = "".obs;
  final password = "".obs;

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  submitLogin() {
    Get.toNamed("/home");
  }
}
