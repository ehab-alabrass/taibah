import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/utils/constanst/app_colors.dart';

class FourthAltamattuWidget extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    double widthInnerContainer = 90.w;
    double heightInnerContainer = 90.h;
    return  Center(
      child:  Column(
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
              'أعمال اليوم العاشر من ذي الحجة',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
              child: Container(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          children: [
                            Container(
                              width: widthInnerContainer,
                              height: heightInnerContainer,
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  image: DecorationImage(
                                      image: AssetImage('assets/images/12.png'),
                                      fit: BoxFit.cover)),
                              alignment: Alignment.topLeft,
                              child: Text('1',style: TextStyle(color: Colors.red,fontSize: 20.sp,fontWeight: FontWeight.bold),),
                            ),
                            Text(
                              'منى',
                              style: TextStyle(
                                  fontFamily: AutofillHints.sublocality,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16.sp),
                            )
                          ],
                        ),
                        Column(
                          children: [
                            Container(
                              width: widthInnerContainer,
                              height: heightInnerContainer,
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  image: DecorationImage(
                                      image: AssetImage('assets/images/11.png'),
                                      fit: BoxFit.fill)),
                              alignment: Alignment.topLeft,
                              child: Text('2',style: TextStyle(color: Colors.red,fontSize: 20.sp,fontWeight: FontWeight.bold),),

                            ),
                            Text(
                              'جمرة العقبة',
                              style: TextStyle(
                                  fontFamily: AutofillHints.sublocality,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16.sp),
                            )
                          ],
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          children: [
                            Container(
                              width: widthInnerContainer,
                              height: heightInnerContainer,
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  image: DecorationImage(
                                      image: AssetImage('assets/images/14.png'),
                                      fit: BoxFit.cover)),
                              alignment: Alignment.topLeft,
                              child: Text('3',style: TextStyle(color: Colors.red,fontSize: 20.sp,fontWeight: FontWeight.bold),),
                            ),
                            Text(
                              'ذبح الهدى',
                              style: TextStyle(
                                  fontFamily: AutofillHints.sublocality,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16.sp),
                            )
                          ],
                        ),
                        Column(
                          children: [
                            Container(
                              width: widthInnerContainer,
                              height: heightInnerContainer,
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  image: DecorationImage(
                                      image: AssetImage('assets/images/15.png'),
                                      fit: BoxFit.cover)),
                              alignment: Alignment.topLeft,
                              child: Text('4',style: TextStyle(color: Colors.red,fontSize: 20.sp,fontWeight: FontWeight.bold),),

                            ),
                            Text(
                              'الحلق والتقصير',
                              style: TextStyle(
                                  fontFamily: AutofillHints.sublocality,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16.sp),
                            )
                          ],
                        ),
                      ],
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          children: [
                            Container(
                              width: widthInnerContainer,
                              height: heightInnerContainer,
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  image: DecorationImage(
                                      image: AssetImage('assets/images/2.png'),
                                      fit: BoxFit.cover)),
                              alignment: Alignment.topLeft,
                              child: Text('5',style: TextStyle(color: Colors.red,fontSize: 20.sp,fontWeight: FontWeight.bold),),
                            ),
                            Text(
                              'طواف الإفاضة',
                              style: TextStyle(
                                  fontFamily: AutofillHints.sublocality,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16.sp),
                            )
                          ],
                        ),
                        Column(
                          children: [
                            Container(
                              width: widthInnerContainer,
                              height: heightInnerContainer,
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  image: DecorationImage(
                                      image: AssetImage('assets/images/5.png'),
                                      fit: BoxFit.cover)),
                              alignment: Alignment.topLeft,
                              child: Text('6',style: TextStyle(color: Colors.red,fontSize: 20.sp,fontWeight: FontWeight.bold),),

                            ),
                            Text(
                              'السعي لمن لم يسعى',
                              style: TextStyle(
                                  fontFamily: AutofillHints.sublocality,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16.sp),
                            )
                          ],
                        ),
                      ],
                    ),

                  ],
                ),
              )),
        ],),
    );
  }

}