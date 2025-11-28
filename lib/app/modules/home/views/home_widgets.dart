import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/home_controller.dart';

Widget userLayout(HomeController c) {
  return Column(children: [userHeader(c), attendButton(c), attendanceLog(c)]);
}

Widget userHeader(HomeController c) {
  return Card(
    surfaceTintColor: Colors.white,
    margin: const EdgeInsets.all(15),
    child: Padding(
      padding: const EdgeInsets.all(10),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(25),
            child: Image.network(c.dummyDisplayPicture, width: 50),
          ),
          const SizedBox(width: 10),
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Good ${c.getTimeOfDay()}",
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                "Name",
                style: GoogleFonts.poppins(
                  fontSize: 22,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const Spacer(),
          Obx(
            () => Text(
              c.currentTime.value,
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

Widget attendButton(HomeController c) {
  return Obx(
    () => Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: TextButton(
        onPressed: () => c.checkAttendance(),
        style: TextButton.styleFrom(
          backgroundColor: c.attendanceStatus.value ? Colors.red : Colors.blue,
          textStyle: GoogleFonts.poppins(),
          foregroundColor: Colors.white,
          minimumSize: Size(Get.width, kTextTabBarHeight),
        ),
        child: Text(c.attendanceStatus.value ? "Check Out" : "Check In"),
      ),
    ),
  );
}

Widget attendanceLog(HomeController c) {
  return Container(
    width: Get.width,
    height: Get.width,
    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
    child: Obx(
      () => ListView.builder(
        itemCount: c.attendanceLog.length,
        itemBuilder: (context, index) {
          return attendanceLogItem(c.attendanceLog[index]);
        },
      ),
    ),
  );
}

Widget attendanceLogItem(String value) {
  return Text(value);
}
