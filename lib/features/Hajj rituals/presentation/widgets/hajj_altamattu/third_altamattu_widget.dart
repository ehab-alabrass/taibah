import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/utils/constanst/app_colors.dart';

class ThirdAltamattuWidget extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    double widthInnerContainer = 200.w;
    double heightInnerContainer = 180.h;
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
              'أعمال يوم عرفة',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
              child: Container(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Align(
                        alignment: Alignment.topLeft,
                        child:    Column(
                          children: [

                            Container(
                              width: widthInnerContainer,
                              height: heightInnerContainer,
                              decoration: BoxDecoration(
                                  border: Border.all(),
                                  borderRadius: BorderRadius.all(Radius.circular(15)),
                                  image: DecorationImage(
                                      image: AssetImage('assets/images/nimra.png'),
                                      fit: BoxFit.fill)),
                              alignment: Alignment.topLeft,
                              child: Text('1',style: TextStyle(color: Colors.red,fontSize: 20.sp,fontWeight: FontWeight.bold),),
                            ),
                            Text(
                              'مسجد نمرة',
                              style: TextStyle(
                                  fontFamily: AutofillHints.sublocality,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16.sp),
                            ),

                          ],
                        )),
                    Align(
                        alignment: Alignment.bottomRight,
                        child:
                        Column(
                          children: [
                            Container(
                              width: widthInnerContainer,
                              height: heightInnerContainer,
                              decoration: BoxDecoration(
                                  border: Border.all(),
                                  borderRadius: BorderRadius.all(Radius.circular(15)),
                                  image: DecorationImage(
                                      image: AssetImage('assets/images/haram_mosque.png'),
                                      fit: BoxFit.fill )),
                              alignment: Alignment.topLeft,
                              child: Text('2',style: TextStyle(color: Colors.red,fontSize: 20.sp,fontWeight: FontWeight.bold),),

                            ),
                            Text(
                              'المشعر الحرام',
                              style: TextStyle(
                                  fontFamily: AutofillHints.sublocality,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16.sp),
                            )
                          ],
                        )),
                  ],
                ),
              )),
        ],),
    );
  }

}