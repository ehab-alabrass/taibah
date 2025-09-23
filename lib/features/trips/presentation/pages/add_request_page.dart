import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taibah/core/navigator_utils.dart';
import 'package:taibah/core/utils/constanst/app_colors.dart';
import 'package:taibah/core/utils/shared/widgets/pick_image_from_galary.dart';
import 'package:taibah/features/trips/data/data_sources/remote/request_remote_data_source.dart';
import 'package:taibah/features/trips/data/repositories/request_repository_impl.dart';
import 'package:taibah/features/trips/domain/entities/show_trip_entity.dart';
import 'package:taibah/features/trips/domain/use_cases/send_request_use_case.dart';
import 'package:taibah/features/trips/presentation/manager/blocs/send_request/send_request_bloc.dart';
import 'package:taibah/features/trips/presentation/widgets/add_request_form.dart';

class AddRequestPage extends StatefulWidget{
  final int tripID;
  final ShowTripEntity entity;
  final int numberOfItem;

  const AddRequestPage({super.key, required this.tripID,required this.entity,required this.numberOfItem});
  @override
  State<StatefulWidget> createState() {
   return _AddRequestPage();
  }

}

class _AddRequestPage extends State<AddRequestPage>{
 late PageController _controller;
 int selectedItem = 0;
List<bool> roomMadinahStatus = [];
 List<bool> roomMakkahStatus = [];
 List<bool> transportStatus = [];
 final formKey = GlobalKey<FormState>();

 bool statusPassport = true;

 void _nextPage() {
   if (selectedItem <widget.numberOfItem) {
     _controller.animateToPage(

       selectedItem + 1,
       duration: Duration(milliseconds: 300),
       curve: Curves.easeInOut,
     );
   }
 }

 void _previousPage() {
   if (selectedItem > 0) {
     _controller.animateToPage(
       selectedItem - 1,
       duration: Duration(milliseconds: 300),
       curve: Curves.easeInOut,
     );
   }
 }
  @override
  void initState() {
    super.initState();
    _controller = PageController(initialPage: selectedItem);

    for(int i =0 ;i<widget.entity.trip!.transport!.transportSeats!.length;i++){
      transportStatus.add(false);
    }
    if(widget.entity.trip!.hotels!.first.address=='مكة'){
      for(int i =0 ;i<widget.entity.trip!.hotels!.first.rooms!.length;i++){
        roomMakkahStatus.add(false);
      }
      for(int i =0 ;i<widget.entity.trip!.hotels![1].rooms!.length;i++){
        roomMadinahStatus.add(false);
      }
    }else{
      for(int i =0 ;i<widget.entity.trip!.hotels!.first.rooms!.length;i++){
        roomMadinahStatus.add(false);
      }
      for(int i =0 ;i<widget.entity.trip!.hotels![1].rooms!.length;i++){
        roomMakkahStatus.add(false);
      }
    }



  }
  @override
  Widget build(BuildContext context) {
 return Scaffold(
   appBar: AppBar(
     leading: IconButton(onPressed: (){
       pop(context);
     },icon: Icon(Icons.arrow_back,color: AppColors.primary,),),
     backgroundColor: AppColors.fourthColor,
     title: Text('إرسال طلب',),
     centerTitle: true,
   ),
   body: BlocProvider(create: (_){
     return SendRequestBloc(useCase: SendRequestUseCase(repository: RequestRepositoryImpl(remoteDataSource:
     RequestRemoteDataSourceWithDio(dio: Dio()))));
   },
   child: BlocConsumer<SendRequestBloc,SendRequestState>(
     listener: (context,state){
       if(state is SendRequestSuccess){
         
         ScaffoldMessenger.of(context).showSnackBar(
           SnackBar(content: Text('تم إرسال الطلب'),backgroundColor: Colors.green,),
         );
       }
       if(state is SendRequestFailed){
         ScaffoldMessenger.of(context).showSnackBar(
           SnackBar(content: Text('تعذر إرسال الطلب'),backgroundColor: Colors.red,),
         );
       }
     },
     builder: (context,state){
       return Column(


         children: [
           Expanded(
             child: Container(
               width: 375.w,
               height: 200.h,
               alignment: Alignment.center,
               child: PageView(
                 onPageChanged: (index){
                   setState(() {
                     selectedItem=index;
                   });
                 },
                 controller: _controller,
                 children: [

                   Column(
                     mainAxisAlignment: MainAxisAlignment.center,
                     crossAxisAlignment: CrossAxisAlignment.center,
                     children: [

                       Text('إختيار غرفة لفندق مكة'
                         ,style: TextStyle(fontWeight: FontWeight.bold,color: AppColors.primary,
                           fontSize: 20.sp),),
                       SizedBox(height: 25.h,),
                       Container(
                         height: 500.h,
                         width: 350.w,
                         alignment: Alignment.center,
                         decoration: BoxDecoration(
                             borderRadius: BorderRadius.circular(5),
                             border: Border.all(color: Colors.black.withOpacity(0.05),

                             )
                         ),
                         child: ListView.separated(
                             separatorBuilder: (context,index){
                               return Divider(color: Colors.black,);
                             },
                             itemCount: widget.entity.trip!.getMakkahHotel()!.rooms!.length,
                             itemBuilder: (context,index){
                               return Padding(padding: EdgeInsets.all(3.dm),
                                 child: Row(
                                   mainAxisAlignment: MainAxisAlignment.spaceAround,
                                   children: [
                                     Icon(Icons.bedtime_off),
                                     Text('${widget.entity.trip!.getMakkahHotel()!.rooms![index].roomType}'
                                       ,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16.sp),),
                                     Text('${widget.entity.trip!.getMakkahHotel()!.rooms![index].price}'
                                       ,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16.sp,
                                           color: (double.parse(widget.entity.trip!.getMakkahHotel()!.rooms![index].price!)<2000)?
                                       Colors.green:Colors.red),),
                                     IconButton(onPressed: (){
                                       if(!roomMakkahStatus[index]){
                                         context.read<SendRequestBloc>().param.setRoomMakkahID(widget.entity.trip!.getMakkahHotel()!.rooms![index].id);
                                         log('roomId : ${context.read<SendRequestBloc>().param.roomMakkahID}');
                                         for(int i =0 ;i<widget.entity.trip!.getMakkahHotel()!.rooms!.length;i++){
                                           roomMakkahStatus[i]=false;
                                         }
                                         roomMakkahStatus[index] = true;
                                         setState(() {

                                         });
                                       }
                                       else{
                                         context.read<SendRequestBloc>().param.setRoomMakkahID(null);
                                         log('roomId : ${context.read<SendRequestBloc>().param.roomMakkahID}');
                                         for(int i =0 ;i<widget.entity.trip!.getMakkahHotel()!.rooms!.length;i++){
                                           roomMakkahStatus[i]=false;
                                         }

                                         setState(() {

                                         });
                                       }

                                     }, icon: (roomMakkahStatus[index])?Icon(Icons.circle):Icon(Icons.circle_outlined))


                                   ],
                                 ),);

                             }),)

                     ],
                   ),
                   Column(
                     mainAxisAlignment: MainAxisAlignment.center,
                     crossAxisAlignment: CrossAxisAlignment.center,
                     children: [

                       Text('إختيار غرفة لفندق المدينة',style: TextStyle(fontWeight: FontWeight.bold,color: AppColors.primary,
                           fontSize: 20.sp),),
                       SizedBox(height: 25.h,),
                       Container(
                         height: 500.h,
                         width: 350.w,
                         alignment: Alignment.center,
                         decoration: BoxDecoration(
                             borderRadius: BorderRadius.circular(5),
                             border: Border.all(color: Colors.black.withOpacity(0.2),

                             )
                         ),
                         child: ListView.separated(
                             separatorBuilder: (context,index){
                               return Divider(color: Colors.black,);
                             },
                             itemCount: widget.entity.trip!.getMadinahHotel()!.rooms!.length,
                             itemBuilder: (context,index){
                               return Padding(padding: EdgeInsets.all(3.dm),
                                 child: Row(
                                   mainAxisAlignment: MainAxisAlignment.spaceAround,
                                   children: [
                                     Icon(Icons.bedtime_off),
                                     Text('${widget.entity.trip!.getMadinahHotel()!.rooms![index].roomType}'
                                       ,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16.sp),),
                                     Text('${widget.entity.trip!.getMadinahHotel()!.rooms![index].price}'
                                         ,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16.sp,
                                             color: (double.parse(widget.entity.trip!.getMadinahHotel()!.rooms![index].price!)<2000)?
                                             Colors.green:Colors.red)),
                                     IconButton(onPressed: (){
                                       if(!roomMadinahStatus[index]){
                                         context.read<SendRequestBloc>().param.setRoomMadinahID(widget.entity.trip!.getMadinahHotel()!.rooms![index].id);
                                         log('roomId : ${context.read<SendRequestBloc>().param.roomMadinahID}'
                                         );
                                         for(int i =0 ;i<widget.entity.trip!.getMadinahHotel()!.rooms!.length;i++){
                                           roomMadinahStatus[i]=false;
                                         }
                                         roomMadinahStatus[index] = true;
                                         setState(() {

                                         });
                                       }
                                       else{
                                         context.read<SendRequestBloc>().param.setRoomMadinahID(null);
                                         log('roomId : ${context.read<SendRequestBloc>().param.roomMadinahID}');
                                         for(int i =0 ;i<widget.entity.trip!.getMadinahHotel()!.rooms!.length;i++){
                                           roomMadinahStatus[i]=false;
                                         }

                                         setState(() {

                                         });
                                       }

                                     }, icon: (roomMadinahStatus[index])?Icon(Icons.circle):Icon(Icons.circle_outlined))


                                   ],
                                 ),);

                             }),)

                     ],
                   ),


                   //////////////////////////////////////////////////////////////

                   Column(
                     mainAxisAlignment: MainAxisAlignment.center,
                     crossAxisAlignment: CrossAxisAlignment.center,
                     children: [
                       Text('إضافة باسبورت',style: TextStyle(fontWeight: FontWeight.bold,color: AppColors.primary,
                       fontSize: 20.sp),),
                       SizedBox(height: 25.h,),

                       (statusPassport)?Center():
                     Text('قم بإدراج جواز السفر',style: TextStyle(color: Colors.red,fontSize: 18.sp),),
                       PickImageFromGallary(onChanged: (value){
                         setState(() {
                           context.read<SendRequestBloc>().param.setPassport(value);
                           statusPassport=true;
                         });
                       }, image: context.read<SendRequestBloc>().param.passport, path: 'assets/images/passport.jpg',),
                     ],
                   ),
                   Column(
                     mainAxisAlignment: MainAxisAlignment.center,
                     crossAxisAlignment: CrossAxisAlignment.center,
                     children: [
                       Text('إضافة صورة شخصية',style: TextStyle(fontWeight: FontWeight.bold,color: AppColors.primary,
                   fontSize: 20.sp),),
                       SizedBox(height: 25.h,),
                       PickImageFromGallary(onChanged: (value){
                         setState(() {
                           context.read<SendRequestBloc>().param.setPersonalImage(value);
                         });
                       }, image: context.read<SendRequestBloc>().param.personalImage, path: 'assets/images/personal.jpg',),
                     ],
                   ),
                   Column(
                     mainAxisAlignment: MainAxisAlignment.center,
                     crossAxisAlignment: CrossAxisAlignment.center,
                     children: [
                       Text('إضافة صورة هوية',style: TextStyle(fontWeight: FontWeight.bold,color: AppColors.primary,
                           fontSize: 20.sp),),
                       SizedBox(height: 25.h,),
                       PickImageFromGallary(onChanged: (value){
                         setState(() {
                           context.read<SendRequestBloc>().param.setIdentity(value);
                         });
                       }, image: context.read<SendRequestBloc>().param.identity, path: 'assets/images/identity.jpg',),
                     ],
                   ),
                  SingleChildScrollView(child:  Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      AddRequestForm(
                          onChanged: (value){
                            setState(() {
                              context.read<SendRequestBloc>().param = value;
                            });
                          },
                          param: context.read<SendRequestBloc>().param, formKey: formKey),
                      (widget.numberOfItem==6)? TextButton(
                          style: TextButton.styleFrom(
                            backgroundColor: AppColors.fourthColor,
                            fixedSize: Size(100.w, 40.h),
                          ),
                          onPressed: (){
                            bool isValid = formKey.currentState!.validate();
                            if(isValid){
                              // log('number of seates : ${context.read<SendRequestBloc>().param.numberOfSeats}');
                              context.read<SendRequestBloc>().add(
                                  SendRequest(id: widget.tripID,
                                      transportId: widget.entity.trip!.transport!.id!,
                                      hotelMadinahID: widget.entity.trip!.getMadinahHotelID()!,
                                      hotelMakkahID: widget.entity.trip!.getMakkahHotelID()!)
                              );
                            }
                          }, child: (state is SendRequestLoading)?CircularProgressIndicator():
                      Text('تأكيد',style: TextStyle(color: Colors.white,fontSize: 16.sp,fontWeight: FontWeight.bold),)):const SizedBox.shrink()
                    ],),),
                   (widget.numberOfItem==7) ?
                  SingleChildScrollView(
                    child:  Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text('إختيار درجة النقل',style: TextStyle(fontWeight: FontWeight.bold,color: AppColors.primary,
                            fontSize: 20.sp),),
                        SizedBox(height: 25.h,),
                        Container(
                          height: 500.h,
                          width: 350.w,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              border: Border.all(color: Colors.black.withOpacity(0.2),

                              )
                          ),
                          child: ListView.separated(
                              separatorBuilder: (context,index){
                                return Divider(color: Colors.black,);
                              },
                              itemCount: widget.entity.trip!.transport!.transportSeats!.length,
                              itemBuilder: (context,index){
                                return Padding(padding: EdgeInsets.all(3.dm),
                                  child: Row(

                                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                                    children: [
                                      Icon(Icons.flight),
                                      Text('${widget.entity.trip!.transport!.transportSeats![index].seat}',
                                        style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16.sp),),
                                      Text('${widget.entity.trip!.transport!.transportSeats![index].price}',
                                        style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16.sp,color: Colors.green),),
                                      IconButton(onPressed: (){
                                        if(!transportStatus[index]){
                                          context.read<SendRequestBloc>().param.setSeatID(widget.entity.trip!.transport!.transportSeats![index].id);
                                          log('seatID : ${context.read<SendRequestBloc>().param.seatID}');
                                          for(int i =0 ;i<widget.entity.trip!.transport!.transportSeats!.length;i++){
                                            transportStatus[i]=false;
                                          }
                                          transportStatus[index] = true;
                                          setState(() {

                                          });
                                        }
                                        else{
                                          context.read<SendRequestBloc>().param.setSeatID(null);
                                          log('seatID : ${context.read<SendRequestBloc>().param.seatID}');
                                          for(int i =0 ;i<widget.entity.trip!.transport!.transportSeats!.length;i++){
                                            transportStatus[i]=false;
                                          }

                                          setState(() {

                                          });
                                        }

                                      }, icon: (transportStatus[index])?Icon(Icons.circle):Icon(Icons.circle_outlined))


                                    ],
                                  ),);

                              }),),
                        TextButton(
                            style: TextButton.styleFrom(
                              backgroundColor: AppColors.fourthColor,
                              fixedSize: Size(100.w, 40.h),
                            ),
                            onPressed: (){

                              if(context.read<SendRequestBloc>().param.seatID!=null){
                                context.read<SendRequestBloc>().add(
                                    SendRequest(id: widget.tripID,
                                        transportId: widget.entity.trip!.transport!.id!,
                                        hotelMadinahID: widget.entity.trip!.getMadinahHotelID()!,
                                        hotelMakkahID: widget.entity.trip!.getMakkahHotelID()!)
                                );
                              }else{
                                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text('قم بإختيار كرسي')));
                              }
                            }, child: (state is SendRequestLoading)?CircularProgressIndicator():
                        Text('تأكيد',style: TextStyle(color: Colors.white,fontSize: 16.sp,fontWeight: FontWeight.bold),))

                      ],
                    ),
                  ):Center(),

                 ],),
             ),
           ),
           Container(
             color: AppColors.fourthColor,
             padding: EdgeInsets.symmetric(vertical: 8.0),
             child: Row(
               mainAxisAlignment: MainAxisAlignment.spaceBetween,
               children: [
                 // Left arrow
                 IconButton(
                   icon: Icon(Icons.arrow_back, color: Colors.white),
                   onPressed: selectedItem > 0 ? _previousPage : null,
                 ),
                 Row(
                   children: List.generate(
                     widget.numberOfItem,
                         (index) => Container(
                       margin: EdgeInsets.symmetric(horizontal: 4),
                       width: 10,
                       height: 10,
                       decoration: BoxDecoration(
                         shape: BoxShape.circle,
                         color: selectedItem == index
                             ? Colors.white
                             : Colors.grey,
                       ),
                     ),
                   ),
                 ),

                 // Right arrow
                 IconButton(
                     icon: Icon(Icons.arrow_forward, color: Colors.white),
                     onPressed: (){
                       if(selectedItem==0){
                         if(context.read<SendRequestBloc>().param.roomMakkahID==null){

                           ScaffoldMessenger.of(context).showSnackBar(
                             SnackBar(
                               content: Text('قم بإختيار غرفة'),
                               backgroundColor: Colors.red,
                               duration: Duration(microseconds: 100),
                             ),
                           );
                         }else{
                           _nextPage();
                         }
                       }
                       else if (selectedItem==1){
                         if(context.read<SendRequestBloc>().param.roomMadinahID==null){

                           ScaffoldMessenger.of(context).showSnackBar(
                             SnackBar(
                               content: Text('قم بإختيار غرفة'),
                               backgroundColor: Colors.red,
                               duration: Duration(microseconds: 100),
                             ),
                           );
                         }else{
                           _nextPage();
                         }
                       }


                       else if(selectedItem==2) {
                         if(context.read<SendRequestBloc>().param.passport==null){
                           setState(() {
                             statusPassport=false;
                           });

                           ScaffoldMessenger.of(context).showSnackBar(
                             SnackBar(
                               content: Text('قم بإدراج جواز السفر'),
                               backgroundColor: Colors.red,
                               duration: Duration(microseconds: 100),
                             ),
                           );
                         }else{
                           _nextPage();
                         }

                       }
                       else if(selectedItem==3) {
                         if(context.read<SendRequestBloc>().param.personalImage==null){

                           ScaffoldMessenger.of(context).showSnackBar(
                             SnackBar(
                               content: Text('قم بإدراج صورة شخصية'),
                               backgroundColor: Colors.red,
                               duration: Duration(microseconds: 100),
                             ),
                           );
                         }else{
                           _nextPage();
                         }

                       }
                       else if(selectedItem==4) {
                         if(context.read<SendRequestBloc>().param.identity==null){

                           ScaffoldMessenger.of(context).showSnackBar(
                             SnackBar(
                               content: Text('قم بإدراج صورة هوية',),
                               backgroundColor: Colors.red,
                               duration: Duration(microseconds: 100),
                             ),
                           );
                         }else{
                           _nextPage();
                         }

                       }
                       else if (selectedItem == 5){
                         if(widget.numberOfItem==7){
                           bool isValid= formKey.currentState!.validate();
                           if(isValid){
                             _nextPage();
                           }
                         }else{
                            null;
                         }
                       } else if(selectedItem==6) {
                         if(widget.entity.trip!.transport!.transportSeats!.isNotEmpty){

                           if(context.read<SendRequestBloc>().param.seatID==null){

                             ScaffoldMessenger.of(context).showSnackBar(
                               SnackBar(
                                 content: Text('قم بإختيار الدرجة'),
                                 backgroundColor: Colors.red,
                                 duration: Duration(microseconds: 100),
                               ),
                             );
                           }else{
                             _nextPage();
                           }}else{
                           _nextPage();
                         }

                       }
                       else  {
                         null;

                       }


                     }
                 ),
               ],
             ),
           ),
         ],);
     },
   ),
   ),
 );
  }


}

