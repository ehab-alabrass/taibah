import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taibah/core/utils/constanst/app_colors.dart';

class OnboardingContent extends StatelessWidget {
  final String title;
  final String? description;
  final String? description2;



  OnboardingContent({
    required this.title,
    required this.description,
    required this.description2,
  });

  @override
  Widget build(BuildContext context) {
    return
      Container(child:
    Column(
      children: [
        Expanded(child: Center()),
        Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(65.w),
              topRight: Radius.circular(65.w)
            ),
            color: AppColors.onboardingContentBackGroundColor,
          ),
          width: 375.w,
          height: 350.h,

          padding: EdgeInsets.all(40),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(title,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: 32.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.black)),
                SizedBox(height: 2.h),
                Text(description??'',
                    style: TextStyle(fontSize: 20.sp, color: Colors.black87),
                    textAlign: TextAlign.center),
                SizedBox(height: 2.h),
                Text(description2??'',
                    style: TextStyle(fontSize: 20.sp, color: AppColors.onboardingContentDescription2Color),
                    textAlign: TextAlign.center),
              ],
            ),
          ),
        )
      ],
    ),
    );
  }
}