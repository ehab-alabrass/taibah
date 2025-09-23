import 'package:google_maps_flutter/google_maps_flutter.dart';

class LnglatClassConstant {
  static const CameraPosition kARAFIH = CameraPosition(
    target: LatLng(21.355763899143085, 39.984244816865214),
    zoom: 14.4746,
  );
  static const CameraPosition kDamascus = CameraPosition(
    target: LatLng(33.50134314867696, 36.24639756988752),
    zoom: 14.4746,
  );
  static const CameraPosition kToDamascus = CameraPosition(
      bearing: 192.8334901395799,
      target: LatLng(33.50134314867696, 36.24639756988752),
      tilt: 59.440717697143555,
      zoom: 19.151926040649414);

  static const CameraPosition kGooglePlex = CameraPosition(
    target: LatLng(37.42796133580664, -122.085749655962),
    zoom: 14.4746,
  );
  static const CameraPosition kLake = CameraPosition(
      bearing: 192.8334901395799,
      target: LatLng(37.43296265331129, -122.08832357078792),
      tilt: 59.440717697143555,
      zoom: 19.151926040649414);
  //33.50134314867696, 36.24639756988752

}
