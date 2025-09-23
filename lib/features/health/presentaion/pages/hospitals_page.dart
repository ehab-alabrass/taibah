import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taibah/core/utils/constanst/app_colors.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart';

class HospitalsPage extends StatefulWidget{
  @override
  State<StatefulWidget> createState() {
   return _HospitalsPage();
  }

}

class _HospitalsPage extends State<HospitalsPage>{
  List<Hospital> hospitals = [
    Hospital(name: 'مشفى الملك فهد', location: 'مكة', phone: '+966525131274'),
    Hospital(name: 'مشفى الملك سلمان', location: 'المدينة', phone: '+966525135587'),
    Hospital(name: 'مشفى الرياض', location: 'مكة', phone: '+966525134679'),
    Hospital(name: 'مشفى الشفاء', location: 'المدينة', phone: '+966525132298'),

  ];
  @override
  Widget build(BuildContext context) {
   return Scaffold(
     appBar: AppBar(),
     body: Container(
       padding: EdgeInsets.all(15.dg),
       alignment: Alignment.center,
       width: 375.w,
       height: 600.h,
       child: ListView.builder(
           itemCount: hospitals.length,
           itemBuilder: (context,index){
             return Padding(padding: EdgeInsets.symmetric(vertical: 15.dg),
             child: Container(width: 360.w,
             height: 110.h,
             decoration: BoxDecoration(
               borderRadius: BorderRadius.circular(15.dg),
               color: AppColors.fourthColor
             ),
               child: Row(
                 mainAxisAlignment: MainAxisAlignment.spaceAround,
                 children: [
                   Column(
                     mainAxisAlignment: MainAxisAlignment.spaceAround,
                     children: [
                     Text(hospitals[index].name,style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 18.sp),),
                       Text(hospitals[index].location,style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 18.sp),)
                   ],),
                   IconButton(onPressed: (){
                     launchUrl(Uri.parse(hospitals[index].phone));
                   }, icon: Icon(Icons.call,size: 35.dg,color: Colors.white,))
                 ],),
             ),);
           }),
     ),
   );
  }

}

class Hospital{
  final String name;
  final String location;
  final String phone;

  Hospital({required this.name, required this.location, required this.phone});
}