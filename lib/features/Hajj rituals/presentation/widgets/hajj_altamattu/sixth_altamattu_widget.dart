import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/utils/constanst/app_colors.dart';

class SixthAltamattuWidget extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    double widthInnerContainer = 300.w;
    double heightInnerContainer = 250.h;
    return  Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Container(
            alignment: Alignment.center,
            height:100.h,
            decoration:BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: AppColors.fourthColor
            ),
            child:   Text(
              'طواف الوداع',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
              child: Container(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [

                        Container(
                          width: widthInnerContainer,
                          height: heightInnerContainer,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(Radius.circular(15)),
                              image: DecorationImage(
                                  image: AssetImage('assets/images/2.png'),
                                  fit: BoxFit.cover)),
                          alignment: Alignment.topLeft,
                        ),
                        Text(
                          'طواف الوداع',
                          style: TextStyle(
                              fontFamily: AutofillHints.sublocality,
                              fontWeight: FontWeight.bold,
                              fontSize: 16.sp),
                        ),

                      ],
                    )
                  ],
                ),
              )),

        ],),
    );
  }

}