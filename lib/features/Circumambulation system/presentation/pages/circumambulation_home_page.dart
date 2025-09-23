import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taibah/core/utils/constanst/app_colors.dart';
import 'package:taibah/features/Circumambulation%20system/presentation/pages/content_page.dart';

class CircumambulationHomePage extends StatefulWidget{
  @override
  State<StatefulWidget> createState() {
   return _CircumambulationHomePage();
  }

}

class _CircumambulationHomePage extends State<CircumambulationHomePage>{
  @override
  Widget build(BuildContext context) {
    double itemHeight = 50.h;
    return
      Stack(children: [
        Positioned.fill(
          child: Image.asset(
            'assets/images/background.jpg',
            fit: BoxFit.fill,
          ),
        ),
      Scaffold(
        backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text('التطويف'),
        centerTitle: true,
      ),
      body: Column(children: [
        Expanded(child: SingleChildScrollView(
            child:Container(
              width: 350.w,
              height: 600.h,
              alignment: Alignment.center,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  Container(
                    width: 300.w,
                    height: itemHeight,
                    decoration: BoxDecoration(
                        color: AppColors.fourthColor
                    ),
                    alignment: Alignment.center,
                    child: TextButton(child:Text('الطواف',style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18.sp
                    ),) ,onPressed: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>
                           ContentPage(index: 0)));
                    },),


                  ),

                  SizedBox(height: 15.h,),
                  Container(
                    width: 300.w,
                    height: itemHeight,
                    decoration: BoxDecoration(
                        color: AppColors.fourthColor
                    ),
                    alignment: Alignment.center,
                    child: TextButton(child:Text('السعي',style: TextStyle(
                    color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18.sp
                    )) ,onPressed: (){

                      Navigator.push(context, MaterialPageRoute(builder: (context)=>
                       ContentPage(index: 1)));

                    },),


                  ),

                ],),

            ))),
        Container(
          height: itemHeight,
          decoration: BoxDecoration(color: AppColors.fourthColor),
        )
      ],)
    )]);
  }

}