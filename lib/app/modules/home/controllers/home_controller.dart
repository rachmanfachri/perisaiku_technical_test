import 'dart:async';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class HomeController extends GetxController {
  final dummyDisplayPicture = "https://randomuser.me/api/portraits/men/5.jpg";

  final currentTime = ''.obs;
  final attendanceStatus = false.obs;
  final attendanceLog = [].obs;

  Timer? _timer;

  @override
  void onInit() {
    updateTime();
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      updateTime();
    });
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }

  void updateTime() {
    currentTime.value = DateFormat('HH:mm:ss').format(DateTime.now());
  }

  getTimeOfDay() {
    final hour = DateTime.now().hour;

    if (hour >= 5 && hour < 12) {
      return 'Morning';
    } else if (hour >= 12 && hour < 17) {
      return 'Afternoon';
    } else if (hour >= 17 && hour < 21) {
      return 'Evening';
    } else {
      return 'Night';
    }
  }

  checkAttendance() async {
    attendanceStatus.value = !attendanceStatus.value;

    // String pos = await _getUserPosition();

    String log =
        "${DateFormat('HH:mm:ss').format(DateTime.now())} "
        "${attendanceStatus.value ? "Check In" : "Check Out"}";

    attendanceLog.insert(0, log);
  }

  // _getPer

  _getUserPosition() async {
    Position userPos = await _determinePosition();
    return "${userPos.latitude}, ${userPos.longitude}";
  }

  Future<Position> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Test if location services are enabled.
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      // Location services are not enabled don't continue
      // accessing the position and request users of the
      // App to enable the location services.
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        // Permissions are denied, next time you could try
        // requesting permissions again (this is also where
        // Android's shouldShowRequestPermissionRationale
        // returned true. According to Android guidelines
        // your App should show an explanatory UI now.
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      // Permissions are denied forever, handle appropriately.
      return Future.error(
        'Location permissions are permanently denied, we cannot request permissions.',
      );
    }

    // When we reach here, permissions are granted and we can
    // continue accessing the position of the device.
    return await Geolocator.getCurrentPosition();
  }
}
