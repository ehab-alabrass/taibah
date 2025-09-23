import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taibah/core/utils/constanst/app_colors.dart';
import 'package:taibah/features/trips/data/data_sources/remote/request_remote_data_source.dart';
import 'package:taibah/features/trips/data/repositories/request_repository_impl.dart';
import 'package:taibah/features/trips/domain/use_cases/show_request_use_case.dart';
import 'package:taibah/features/trips/presentation/manager/blocs/show_request/show_request_bloc.dart';

import '../../../../features/payments/data/data_sources/remote/payment_remote_data_source.dart';
import '../../../../features/payments/data/repositories/payment_repository_impl.dart';
import '../../../../features/payments/domain/use_cases/pay_use_case.dart';
import '../../../../features/payments/presentation/manager/blocs/pay/pay_bloc.dart';

class MyTripPAge extends StatefulWidget{
  @override
  State<StatefulWidget> createState() {
    return _MyTripPAge();
  }

}

class _MyTripPAge extends State<MyTripPAge>{
  @override
  Widget build(BuildContext context) {
    return
      Stack(children: [ Positioned.fill(
      child: Image.asset(
        'assets/images/background.jpg',
        fit: BoxFit.fill,
      ),
    ),
      Scaffold(
        backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: AppColors.fourthColor,
        centerTitle: true,
        title: Text('تفاصيل الطلب',style: TextStyle(color: AppColors.primary,fontWeight: FontWeight.bold,fontSize: 20.sp),),
      ),
      body: BlocProvider(create: (_){
        return ShowRequestBloc(useCase: ShowRequestUseCase(repository: RequestRepositoryImpl(remoteDataSource:
        RequestRemoteDataSourceWithDio(dio: Dio()))))..add(ShowRequest());
      },child: BlocConsumer<ShowRequestBloc,ShowRequestState>(
          builder: (context,stateShow){
            return (stateShow is ShowRequestSuccess)?
        Container(
          width: 375.w,
          height: 650.h,
          alignment: Alignment.center,
          padding: EdgeInsets.symmetric(horizontal: 10.dg),
          child:    Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  (stateShow.entity.request!.isPaid==0&&stateShow.entity.request!.isAccept=='accept')?
                  BlocProvider(create: (_){
                    return PayBloc(useCase: PayUseCase(repository: PaymentRepositoryImpl(remoteDataSource:
                    PaymentRemoteDataSourceWithDio(dio: Dio()))));
                  },
                    child: BlocConsumer<PayBloc,PayState>(builder: (context,state){
                      return MaterialButton(
                        onPressed: (){
                          context.read<PayBloc>().add(
                              Pay(amount: double.parse(stateShow.entity.request!.totalCost!).toInt(),
                                  currency: 'USD',
                              requestID: stateShow.entity.request!.id!),
                          );
                        },
                        color: Colors.green,
                        child: Text('دفع',style: TextStyle(color: Colors.white),),);

                    }, listener: (context,state){
                      if(state is PaySuccess){
                        context.read<ShowRequestBloc>().add(ShowRequest());
                      }
                    }),
                  ):SizedBox.shrink(),
                  Text('${stateShow.entity.request!.status()}',
                  style: TextStyle(color: AppColors.primary,fontWeight: FontWeight.bold,fontSize: 20.sp),),

              ],),


            ],),
        ):
            (stateShow is ShowRequestFailed)?
            Center(child: Text('${stateShow.message}',)):
            (stateShow is ShowRequestLoading)?
            Center(child: CircularProgressIndicator(color: AppColors.primary,),):
            Center();
          },
          listener: (context,stateShow){}),),
    )]);
  }

}