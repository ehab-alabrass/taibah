import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taibah/core/params/campaign_param.dart';
import 'package:taibah/features/My%20campaign/presentation/widgets/campaign_register_form.dart';

import '../../../../core/utils/constanst/app_colors.dart';

class CampaignRegisterPage extends StatefulWidget{
  @override
  State<StatefulWidget> createState() {
   return _CampaignRegisterPage();
  }


}

class _CampaignRegisterPage extends State<CampaignRegisterPage>{
  final  formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Scaffold(
      appBar: AppBar(
        title: const Text('حملتي'),
        centerTitle: true,
        backgroundColor: AppColors.fourthColor,
      ),
      body: Container(
        alignment: Alignment.center,
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(
                width: 350.w,
                height: 50.h,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.accent,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(),

                ),

                child: Text('الرقم الخاص بالحملة',style: TextStyle(
                    color: Colors.black87,
                    fontSize: 22.sp,
                    fontWeight: FontWeight.bold
                ),),
              ),

              Container(
                height: 250.h,
                width: 350.w,
                alignment: Alignment.center,
                child: Icon(Icons.lock_rounded,size: 200.dg,color: Colors.black,),
              ),

              Container(
                width: 350.w,
                height: 80.h,
                alignment: Alignment.center,
                child: CampaignRegisterForm(
                    formKey: formKey,
                    onChanged: (value){

                    }, param: CampaignParam.newParam()),
              ),

              Container(
                width: 320.w,
                height: 50.h,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(30.dg)
                ),
                child: TextButton(

                  onPressed: (){},
                  child: Text('إدخال',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold
                      ,fontSize: 25.sp
                  ),),),
              ),


            ],
          ),
        ),
      ),
    ));
  }

}