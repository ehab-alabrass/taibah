import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/utils/constanst/app_colors.dart';

class SecondIfradWidget extends StatelessWidget{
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
              'أعمال اليوم الثامن من ذي الحجة',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
              child: Container(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                        Column(
                          children: [
                            Text(
                              'المبيت بمنى',
                              style: TextStyle(
                                  fontFamily: AutofillHints.sublocality,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16.sp),
                            ),
                            Container(
                              width: widthInnerContainer,
                              height: heightInnerContainer,
                              decoration: BoxDecoration(
                                  border: Border.all(),
                                  borderRadius: BorderRadius.all(Radius.circular(15)),
                                  image: DecorationImage(
                                      image: AssetImage('assets/images/12.png'),
                                      fit: BoxFit.cover)),
                              alignment: Alignment.topLeft,
                              child: Text('1',style: TextStyle(color: Colors.red,fontSize: 20.sp,fontWeight: FontWeight.bold),),
                            ),

                          ],
                        ),
                        Column(
                          children: [
                            Container(
                              width: widthInnerContainer,
                              height: heightInnerContainer,
                              decoration: BoxDecoration(
                                border: Border.all(),
                                  borderRadius: BorderRadius.all(Radius.circular(15)),
                                  image: DecorationImage(
                                      image: AssetImage('assets/images/8.png'),
                                      fit: BoxFit.fill)),
                              alignment: Alignment.topLeft,
                              child: Text('2',style: TextStyle(color: Colors.red,fontSize: 20.sp,fontWeight: FontWeight.bold),),

                            ),
                            Text(
                              'مسجد الخيف',
                              style: TextStyle(
                                  fontFamily: AutofillHints.sublocality,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16.sp),
                            )
                          ],
                        ),
                      ],
                    ),


              )),
        ],),
    );
  }

}