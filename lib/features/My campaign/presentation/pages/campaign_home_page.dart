import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taibah/core/utils/constanst/app_colors.dart';
import 'package:taibah/features/My%20campaign/presentation/pages/campaign_register_page.dart';

class CampaignHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    double innerContainerHeight = 50.h;
    double innerContainerWidth = 350.w;
    double outerContainerHeight = 150.h;

    return SafeArea(
        child: Scaffold(
            appBar: AppBar(
              title: const Text('حملتي'),
              centerTitle: true,
              backgroundColor: AppColors.fourthColor,
            ),
            body: Center(
              child: Container(
                height: outerContainerHeight,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    GestureDetector(child:
                    Container(
                      width: innerContainerWidth,
                      height: innerContainerHeight,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(15)),
                          color: AppColors.primary),
                      child: Text(
                        'حاج/معتمر',
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18.sp),
                      ),
                    ),
                      onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>
                      CampaignRegisterPage()));
                      log('haj');
                      },

                    ),
                    GestureDetector(child:
                    Container(
                      width: innerContainerWidth,
                      height: innerContainerHeight,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(15)),
                          color: AppColors.primary),
                      child: Text(
                        'مرشد',
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18.sp),
                      ),
                    ),
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>
                          CampaignRegisterPage()));
                       log('guide');
                    },
                    ),
                  ],
                ),
              ),
            )));
  }
}
