import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:taibah/core/utils/constanst/app_colors.dart';

class HaramGuideHomePage extends StatefulWidget{
  @override
  State<StatefulWidget> createState() {
   return _HaramGuideHomePage();
  }

}

class _HaramGuideHomePage extends State<HaramGuideHomePage>{
  late GoogleMapController _mapController;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
          appBar: AppBar(title: Text('دليل الحرم',style: TextStyle(color: Colors.white,fontSize: 20.sp,fontWeight: FontWeight.bold),

          ),
          centerTitle: true,
          ),
          body:SingleChildScrollView(
            child:  Container(
              alignment: Alignment.center,
              padding: EdgeInsets.all(5.dm),
              width: 450.w,
              height: 800.h,
              child: GoogleMap(
                mapType: MapType.hybrid,
                initialCameraPosition:  const CameraPosition(
                  target: LatLng(21.42634726173891,39.817726327873785),
                  zoom: 10.5,
                ),
                onTap: (value){
                  log('on tap latitude : ${value.latitude}\n'
                      'on tap longitude : ${value.longitude}');
                },
                onMapCreated: (controller) {
                  _mapController = controller;
                },
                markers: {
                  Marker(markerId: MarkerId('hajj street')
                    ,
                    position: LatLng(21.457753988017796, 39.81125043180137),
                    infoWindow: InfoWindow(
                      title: 'شارع الحج',
                    ),
                  ),
                  Marker(markerId: MarkerId('haram mousk'),
                    position: LatLng(21.42397253641548, 39.8260892913305),
                    infoWindow: InfoWindow(
                      title: 'المسجد الحرام',
                    ),
                  ),
                  Marker(markerId: MarkerId('omrah door')
                    ,
                    position: LatLng(21.423093633222084, 39.823964981790716),
                    infoWindow: InfoWindow(
                      title: 'باب العمرة',
                    ),
                  ),
                  Marker(markerId: MarkerId('saffaa and marwa')
                    ,
                    position: LatLng(21.422228204659174, 39.82735043474739),
                    infoWindow: InfoWindow(
                      title: 'الصفا والمروة',
                    ),
                  ),
                  Marker(markerId: MarkerId('kaabah')
                    ,
                    position: LatLng(21.422642690530655, 39.826309737649616),
                    infoWindow: InfoWindow(
                      title: 'الكعبة',
                    ),
                  ),
                  Marker(markerId: MarkerId('arafat')
                    ,
                    position: LatLng(21.348049745309645, 39.985146041373),
                    infoWindow: InfoWindow(
                      title: 'عرفات',
                    ),
                  ),
                  Marker(markerId: MarkerId('manah village')
                    ,
                    position: LatLng(21.414524307027218, 39.89437419618755),
                    infoWindow: InfoWindow(
                      title: 'وادي منى',
                    ),
                  ),
                  Marker(markerId: MarkerId('abo taleb')
                    ,
                    position: LatLng(21.35540418092215,39.98600434825776),
                    infoWindow: InfoWindow(
                      title: 'شعب أبي طالب',
                    ),
                  ),
                  Marker(markerId: MarkerId('arafah mointin')
                    ,
                    position: LatLng(21.457753988017796, 39.81125043180137),
                    infoWindow: InfoWindow(
                      title: 'جبل عرفة',
                    ),
                  ),
                },
                myLocationEnabled: true,
                myLocationButtonEnabled: true,

              ),
            ),
          ),
        ));
  }

}