import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taibah/core/utils/constanst/app_colors.dart';
import 'package:taibah/features/track/data/data_sources/remote/location_remote_data_source.dart';
import 'package:taibah/features/track/data/repositories/location_repository_impl.dart';
import 'package:taibah/features/track/domain/use_cases/get_users_locations_use_case.dart';
import 'package:taibah/features/track/presentation/manager/blocs/get_users_locations/get_users_locations_bloc.dart';
import 'package:taibah/features/track/presentation/pages/map_guide_location.dart';

class GuideLocationHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.fourthColor,
          title: Text('اعضاء الحملة',style: TextStyle(color: Colors.white,fontSize: 20.sp,
        fontWeight: FontWeight.bold),),
        centerTitle: true,),
        body: BlocProvider(create: (_) {
      return GetUsersLocationsBloc(
          useCase: GetUsersLocationsUseCase(
              repository: LocationRepositoryImpl(
                  remoteDataSource:
                  LocationRemoteDataSourceWithDio(dio: Dio()))))..add(GetUsersLocations());
    },
      child: BlocConsumer<GetUsersLocationsBloc,GetUsersLocationsState>(
        listener: (context,state){
          if(state is GetUsersLocationsSuccess){

          }
        },
        builder: (context,state){
          return (state is GetUsersLocationsLoading)?Center(child: CircularProgressIndicator(),):
          (state is GetUsersLocationsSuccess)?
          Center(child: Container(
            width: 375.w,
            height: 800.h,
            padding: EdgeInsets.symmetric(vertical: 15.dg),
            alignment: Alignment.center,
            child: ListView.separated(
                itemBuilder: (context,index){
                  return GestureDetector(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>
                          MapGuideLocation(user: state.entity.data![index])));
                    },
                    child: Container(
                      decoration: BoxDecoration(

                      ),
                      width: 300.w,
                      height: 40.h,

                      alignment: Alignment.center,
                      child:  Text('${state.entity.data![index].userName}'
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
                itemCount: state.entity.data!.length),
          ),):(state is GetUsersLocationsFailed)?Center(child: Text('${state.message}'),):
          Center();
        },

      ),)));
  }
}
