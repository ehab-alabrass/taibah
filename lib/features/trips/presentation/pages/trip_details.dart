
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taibah/core/utils/constanst/app_colors.dart';
import 'package:taibah/core/utils/constanst/text_constant.dart';
import 'package:taibah/features/trips/data/data_sources/remote/trips_remote_data_source.dart';
import 'package:taibah/features/trips/data/repositories/trips_repository_impl.dart';
import 'package:taibah/features/trips/domain/use_cases/show_trip_use_case.dart';
import 'package:taibah/features/trips/presentation/manager/blocs/show_trip/show_trip_bloc.dart';
import 'package:taibah/features/trips/presentation/pages/add_request_page.dart';

import '../../domain/use_cases/rate_trip_use_case.dart';
import '../manager/blocs/rate_trip/rate_trip_bloc.dart';
import '../widgets/rating_form.dart';

class TripDetails extends StatefulWidget {
  final int tripID;

  const TripDetails({super.key, required this.tripID});
  @override
  State<StatefulWidget> createState() {
    return _TripDetails();
  }
}

class _TripDetails extends State<TripDetails> {
  final formKey = GlobalKey<FormState>();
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
        title: Text('تفاصيل الرحلة',style: TextStyle(color: Colors.white,fontSize: 20.sp,fontWeight: FontWeight.bold),),
        centerTitle: true,
      ),
      body: BlocProvider(
        create: (_) {
          return ShowTripBloc(
              useCase: ShowTripUseCase(
                  repository: TripsRepositoryImpl(
                      remoteDataSource:
                          TripsRemoteDataSourceWithDio(dio: Dio()))))
            ..add(ShowTrip(id: widget.tripID));
        },
        child: BlocConsumer<ShowTripBloc, ShowTripState>(
            builder: (context, stateShow) {
              return (stateShow is ShowTripLoading)
                  ? Center(
                      child: CircularProgressIndicator(),
                    )
                  : (stateShow is ShowTripFailed)
                      ? Center(
                          child: Text('${stateShow.message}'),
                        )
                      : (stateShow is ShowTripSuccess)
                          ? SingleChildScrollView(child: Container(
                alignment: Alignment.center,
                height: 800.h,
                child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  // Container(
                  //   alignment: Alignment.center,
                  //   padding: EdgeInsets.symmetric(horizontal: 25.dm),
                  //   height: 100,
                  //   child: Row(
                  //     mainAxisAlignment:
                  //         MainAxisAlignment.spaceBetween,
                  //     children: [
                  //       (stateShow.entity.trip!.type=='umrah')?
                  //       Text('عمرة'):
                  //       Text('حج')
                  //       ,
                  //       Text('مكتب ${stateShow.entity.trip!.office!.name}'),
                  //     ],
                  //   ),
                  // ),
                  Container(
                    width: 350.w,
                    height: 500.h,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: AppColors.fourthColor,
                    ),
                    child: ListView(
                      children: [
                        Container(
                          alignment: Alignment.center,
                          padding: EdgeInsets.all(2.dm),
                          height: 60,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  (stateShow.entity.trip!.type=='umrah')?
                                  Text('نوع الرحلة : عمرة',style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 20.sp
                                  ),):
                                  Text('نوع الرحلة : حج',style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 20.sp
                                  ),)
                                ],
                              ),

                            ],
                          ),
                        ),
                        Divider(
                          color: Colors.black,
                          thickness: 2,
                        ),
                        Container(
                          alignment: Alignment.center,
                          padding: EdgeInsets.all(2.dm),
                          height: 60,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text('المكتب : ${stateShow.entity.trip!.office!.name}',style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 20.sp
                                  ),)
                                ],
                              ),

                            ],
                          ),
                        ),
                        Divider(
                          color: Colors.black,
                          thickness: 2,
                        ),
                        Container(
                          alignment: Alignment.center,
                          padding: EdgeInsets.all(2.dm),
                          height: 200,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text('تبدأ : ${stateShow.entity.trip!.getStartDate()}',
                                    style: TextStyle(
                                        fontSize: 16.sp,
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold
                                    ),),



                                ],
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text('تنتهي : ${stateShow.entity.trip!.getEndDate()}',
                                    style: TextStyle(
                                        fontSize: 16.sp,
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold
                                    ),),



                                ],
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text('الإقامة في مكة : ${stateShow.entity.trip!.daysNumMakkah} أيام ',
                                    style: TextStyle(
                                        fontSize: 16.sp,
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold
                                    ),),


                                ],
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text('الإقامة في المدينة : ${stateShow.entity.trip!.daysNumMadinah} أيام ',
                                    style: TextStyle(
                                        fontSize: 16.sp,
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold
                                    ),),


                                ],
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text('فندق مكة : ${stateShow.entity.trip!.getMakkahHotel()!.hotelName}',
                                    style: TextStyle(
                                        fontSize: 16.sp,
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold
                                    ),),


                                ],
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text('فندق المدينة : ${stateShow.entity.trip!.getMadinahHotel()!.hotelName}',
                                    style: TextStyle(
                                        fontSize: 16.sp,
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold
                                    ),),


                                ],
                              ),
                            ],
                          ),
                        ),
                        Divider(
                          color: Colors.black,
                          thickness: 2,
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 2.dg),

                          height: 60,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text('وسيلة النقل المتوفرة لهذه الرحلة : ${stateShow.entity.trip!.getTransport()}',
                                    style: TextStyle(
                                        fontSize: 16.sp,
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold
                                    ),),


                                ],
                              ),
                            ],
                          ),
                        ),
                        Divider(
                          color: Colors.black,
                          thickness: 2,
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 2.dg),

                          height: 60,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text('المرشد السؤول عن هذه الرحلة : ${stateShow.entity.trip!.getGuideName()}',
                                    style: TextStyle(
                                        fontSize: 16.sp,
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold
                                    ),),


                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                      height: 100,
                      alignment: Alignment.center,
                      child:Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          TextButton(
                            style: TextButton.styleFrom(
                                backgroundColor: AppColors.fourthColor,
                                fixedSize: Size(120.w, 40.h)),
                            onPressed: () {
                              showDialog(context: context,
                                  builder: (_){
                                    return AlertDialog(
                                      title: Text('شروط حجز الرحلة',style: TextStyle(
                                          color: AppColors.fourthColor,
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.bold
                                      ),),
                                      content: SingleChildScrollView(
                                        child: Container(
                                            width: 350.w,
                                            height: 500.h,
                                            alignment: Alignment.center,
                                            child: Text('${TextConstant.conditions}',style: TextStyle(
                                                fontWeight: FontWeight.bold
                                            ),)
                                        ),
                                      ),
                                      actions: [
                                        TextButton(onPressed: (){
                                          Navigator.of(context).pop();
                                        }, child: Text('إلغاء',style: TextStyle(
                                            color: AppColors.fourthColor,
                                            fontSize: 16.sp,
                                            fontWeight: FontWeight.bold
                                        ),)),
                                        TextButton(onPressed: (){
                                          Navigator.of(context).pop();
                                          Navigator.push(context, MaterialPageRoute(builder: (context)=>
                                              AddRequestPage(tripID: widget.tripID, entity: stateShow.entity,
                                                numberOfItem: (stateShow.entity.trip!.transport!.transportSeats!.isNotEmpty)?7:6,)));
                                        }, child: Text('موافق',style: TextStyle(
                                            color: AppColors.fourthColor,
                                            fontSize: 16.sp,
                                            fontWeight: FontWeight.bold
                                        ),)),
                                      ],
                                    );
                                  });

                            },
                            child: Text('حجز',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
                          ),
                          TextButton(
                            style: TextButton.styleFrom(backgroundColor: AppColors.fourthColor,
                                fixedSize: Size(120.w, 40.h)),
                            onPressed: () {
                              showDialog(context: context,
                                  builder: (_){
                                    return AlertDialog(
                                      title: Text('تقييم الرحلة  ',style: TextStyle(
                                          color: AppColors.fourthColor,
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.bold
                                      ),),
                                      content: Container(
                                        width: 350.w,
                                        height: 300.h,
                                        alignment: Alignment.center,
                                        child: BlocProvider(create: (_){
                                          return RateTripBloc(useCase: RateTripUseCase(repository: TripsRepositoryImpl(remoteDataSource:
                                          TripsRemoteDataSourceWithDio(dio: Dio())
                                          )));
                                        },
                                          child: BlocConsumer<RateTripBloc,RateTripState>(builder: (context,state){
                                            return Container(
                                              width: 375.w,
                                              alignment: Alignment.center,
                                              child: Column(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                children: [
                                                  RatingBar(
                                                      minRating: 1,
                                                      maxRating: 5,
                                                      initialRating: 1,
                                                      ratingWidget:  RatingWidget(
                                                        full: Icon(Icons.star,color: Colors.amber,),
                                                        half: Icon(Icons.star,color: Colors.grey,),
                                                        empty: Icon(Icons.star,color: Colors.grey,),),
                                                      onRatingUpdate: (value){
                                                        setState(() {

                                                          context.read<RateTripBloc>().param.setRate(value.toInt());
                                                        });
                                                        log('rate : ${ context.read<RateTripBloc>().param.rate}');


                                                      })
                                                  ,
                                                  AddRatingForm(
                                                      onChanged: (value){
                                                        setState(() {
                                                          context.read<RateTripBloc>().param = value;
                                                        });
                                                      },
                                                      param: context.read<RateTripBloc>().param,
                                                      formKey: formKey),
                                                  TextButton(
                                                      style: TextButton.styleFrom(fixedSize: Size(100.w, 30.h),
                                                          backgroundColor: AppColors.fourthColor),
                                                      onPressed: (){
                                                        bool isValid = formKey.currentState!.validate();
                                                        if(isValid){

                                                          context.read<RateTripBloc>().
                                                          add(RateTrip(param: context.read<RateTripBloc>().param, id: widget.tripID));

                                                        }
                                                      }, child:(state is RateTripLoading)?
                                                  CircularProgressIndicator(color: Colors.white,):
                                                  Text('إضافة',style: TextStyle(
                                                      color: Colors.white,
                                                      fontWeight: FontWeight.bold,
                                                      fontSize: 16.sp
                                                  ),))
                                                ],
                                              ),
                                            );
                                          }, listener: (_,state){

                                          }),),
                                      ),
                                      actions: [
                                        TextButton(onPressed: (){
                                          Navigator.of(context).pop();
                                        }, child: Text('إلغاء',style: TextStyle(
                                            color: AppColors.fourthColor,
                                            fontSize: 16.sp,
                                            fontWeight: FontWeight.bold
                                        ),)),
                                      ],
                                    );
                                  });
                            },
                            child: Text('تقييم',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
                          ),
                        ],
                      )
                  ),
                ],
              ),),)
                          : Center();
            },
            listener: (context, state) {}),
      ),
    )]);
  }
}
