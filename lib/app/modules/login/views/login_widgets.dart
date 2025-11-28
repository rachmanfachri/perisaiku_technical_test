import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/login_controller.dart';

Widget loginForm(LoginController c) {
  return Container(
    width: Get.width,
    padding: const EdgeInsets.all(20),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          "Login",
          style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 20),
        loginTextField(c, label: "User Name"),
        loginTextField(c, label: "Password", isObscured: true),
        submitLoginButton(c),
      ],
    ),
  );
}

Widget loginTextField(
  LoginController c, {
  required String label,
  bool isObscured = false,
}) {
  final inObscurity = isObscured.obs;

  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 10),
    child: Obx(
      () => TextField(
        style: GoogleFonts.poppins(fontSize: 14),
        obscureText: inObscurity.value,
        decoration: InputDecoration(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          fillColor: Colors.white,
          labelText: label,
          hintText: "Enter your ${label.toLowerCase()}",
          hintStyle: GoogleFonts.poppins(fontSize: 14),
          labelStyle: GoogleFonts.poppins(fontSize: 14),
          floatingLabelStyle: GoogleFonts.poppins(color: Colors.blue),
          suffixIcon:
              isObscured
                  ? InkWell(
                    borderRadius: BorderRadius.circular(30),
                    onTap: () => inObscurity.value = !inObscurity.value,
                    child: Icon(
                      inObscurity.value
                          ? Icons.visibility
                          : Icons.visibility_off,
                      size: 15,
                    ),
                  )
                  : null,
        ),
        onChanged: (value) {},
      ),
    ),
  );
}

Widget submitLoginButton(LoginController c) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 10),
    child: TextButton(
      onPressed: () => c.submitLogin(),
      style: TextButton.styleFrom(
        backgroundColor: Colors.blue,
        textStyle: GoogleFonts.poppins(),
        foregroundColor: Colors.white,
        minimumSize: Size(Get.width, kTextTabBarHeight),
      ),
      child: Text("Login"),
    ),
  );
}
