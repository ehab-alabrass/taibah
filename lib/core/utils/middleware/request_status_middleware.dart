import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../features/trips/data/data_sources/remote/request_remote_data_source.dart';
import '../../../features/trips/data/repositories/request_repository_impl.dart';
import '../../../features/trips/domain/use_cases/has_request_use_case.dart';
import '../../../features/trips/presentation/manager/blocs/has_request/has_request_bloc.dart';
import '../constanst/app_colors.dart';


class RequestStatusMiddleware extends StatelessWidget {
  final Widget availableScreen;

  const RequestStatusMiddleware({super.key, required this.availableScreen});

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
        availableScreen:
        const Center()
        ;


      }
      , listener: (context,state){}),);
  }
}