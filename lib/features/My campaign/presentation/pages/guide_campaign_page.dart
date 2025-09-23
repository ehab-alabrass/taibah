import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/constanst/app_colors.dart';
import '../../data/data_sources/remote/campaign_remote_data_source.dart';
import '../../data/repositories/campaign_repository_impl.dart';
import '../../domain/use_cases/get_guide_campaign_use_case.dart';
import '../manager/blocs/get_guide_campaign/get_guide_campaign_bloc.dart';

class GuideCampaignPage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
   return SafeArea(child: Scaffold(
       appBar: AppBar(
         backgroundColor: AppColors.fourthColor,
         title: Text('اعضاء الحملة',style: TextStyle(color: Colors.white,fontSize: 20.sp,
             fontWeight: FontWeight.bold),),
         centerTitle: true,),
       body: BlocProvider(create: (_) {
         return GetGuideCampaignBloc(
             useCase: GetGuideCampaignUseCase(
                 repository: CampaignRepositoryImpl(
                     remoteDataSource:
                     CampaignRemoteDataSourceWithDio(dio: Dio()))))..add(GetGuideCampaign());
       },
         child: BlocConsumer<GetGuideCampaignBloc,GetGuideCampaignState>(
           listener: (context,state){
             if(state is GetGuideCampaignSuccess){

             }
           },
           builder: (context,state){
             return (state is GetGuideCampaignLoading)?Center(child: CircularProgressIndicator(),):
             (state is GetGuideCampaignSuccess)?
             Center(child: Container(
               width: 375.w,
               height: 800.h,
               padding: EdgeInsets.symmetric(vertical: 15.dg),
               alignment: Alignment.center,
               child: ListView.separated(
                   itemBuilder: (context,index){
                     return GestureDetector(
                       onTap: (){

                       },
                       child: Container(
                         decoration: BoxDecoration(

                         ),
                         width: 300.w,
                         height: 40.h,

                         alignment: Alignment.center,
                         child:  Text('${state.entity.data!.members![index].user!.getFullName()}'
                           ,style: TextStyle(
                               color: AppColors.primary,
                               fontWeight: FontWeight.bold,
                               fontSize: 25.sp
                           ),),
                       ),
                     );
                   },
                   separatorBuilder: (context,index){
                     return Divider();
                   },
                   itemCount: state.entity.data!.members!.length),
             ),):(state is GetGuideCampaignFailed)?Center(child: Text('${state.message}'),):
             Center();
           },

         ),)));
  }

}