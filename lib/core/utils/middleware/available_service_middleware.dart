import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taibah/core/utils/constanst/app_colors.dart';
import 'package:taibah/features/trips/data/data_sources/remote/request_remote_data_source.dart';
import 'package:taibah/features/trips/data/repositories/request_repository_impl.dart';
import 'package:taibah/features/trips/domain/use_cases/has_request_use_case.dart';
import 'package:taibah/features/trips/presentation/manager/blocs/has_request/has_request_bloc.dart';


class AvailableServiceMiddleware extends StatelessWidget{
  final Widget availableScreen;


  const AvailableServiceMiddleware({super.key, required this.availableScreen});

  @override
  Widget build(BuildContext context) {
  return  BlocProvider(create: (_){
      return HasRequestBloc(useCase: HasRequestUseCase(repository: RequestRepositoryImpl(remoteDataSource:
      RequestRemoteDataSourceWithDio(dio: Dio())
      )))..add(HasRequest());
    },child: BlocConsumer<HasRequestBloc,HasRequestState>(
        builder: (context,state){
          return (state is HasRequestLoading)?
              Center(child: CircularProgressIndicator(color: AppColors.primary,),):
          (state is HasRequestFailed)?
              Center(child: Text('${state.message}'),):
          (state is HasRequestSuccess)?
          (state.entity.status==0)?
              Center(child: Text('قم بحجز رحلة',style:
              TextStyle(color: AppColors.primary,fontSize: 25.sp,
                fontWeight: FontWeight.bold,
              ),),):
          (state.entity.status==1)?
          Center(child: Text('طلبك قيد المعالجة',style:
          TextStyle(color: AppColors.primary,fontSize: 25.sp,
            fontWeight: FontWeight.bold,
          ),),):
          (state.entity.status==2)?
          Center(child: Text('طلبك بإنتظار الدفع',style:
          TextStyle(color: AppColors.primary,fontSize: 25.sp,
            fontWeight: FontWeight.bold,
          ),),):
          (state.entity.status==3)?
          availableScreen:
              Center(child: Text('طلبك مرفوض راجع الطلب',style:
              TextStyle(color: AppColors.primary,fontSize: 25.sp,
                fontWeight: FontWeight.bold,
              ),),):
          const Center()
          ;


        }
        , listener: (context,state){}),);
  }


}

