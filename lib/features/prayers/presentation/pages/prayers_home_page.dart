import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taibah/core/utils/constanst/app_colors.dart';
import 'package:taibah/features/prayers/data/data_sources/remote/prayer_remote_data_source.dart';
import 'package:taibah/features/prayers/data/repositories/prayer_repository_impl.dart';
import 'package:taibah/features/prayers/domain/use_cases/get_prayers_use_case.dart';
import 'package:taibah/features/prayers/presentation/manager/blocs/get_prayers/get_prayers_bloc.dart';
import 'package:taibah/features/prayers/presentation/pages/prayer_content_page.dart';

class PrayersHomePage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
   return
     Stack(children: [
       Positioned.fill(
         child: Image.asset(
           'assets/images/background.jpg',
           fit: BoxFit.fill,
         ),
       ),
     Scaffold(
       backgroundColor: Colors.transparent,
     appBar: AppBar(
       title: Text('الأدعية'),
       centerTitle: true,

     ),
     body: Column(
       mainAxisAlignment: MainAxisAlignment.end,
       children: [
         SizedBox(height: 10.h,),
         BlocProvider(create: (_){
           return GetPrayersBloc(useCase: GetPrayersUseCase(repository: PrayerRepositoryImpl(remoteDataSource:
           PrayerRemoteDataSourceWithDio(dio: Dio(

           )))))..add(GetPrayers());
         },
         child: BlocConsumer<GetPrayersBloc,GetPrayersState>(
           listener: (_,state){},
           builder: (context,state){
             return (state is GetPrayersLoading)?
                 CircularProgressIndicator(color: AppColors.accent,):
             (state is GetPrayersSuccess)?
             Expanded(
                 child: Container(

               child: ListView.builder(
                 itemCount: state.entity.data!.length,
                 itemBuilder: (context,index){
                   return Padding(padding: EdgeInsets.symmetric(vertical: 10.dm,horizontal: 25.dm),
                     child:GestureDetector(
                       onTap: (){
                         Navigator.push(context, MaterialPageRoute(builder: (context)=>
                         PrayerContentPage(selectedID: index, prayers: state.entity.data??[])
                         ));
                       },
                       child: Container(
                       width: 200.w,
                       height: 50.h,
                       alignment: Alignment.center,
                       decoration: BoxDecoration(
                         borderRadius: BorderRadius.all(Radius.circular(5)),
                         color: AppColors.fourthColor,
                       ),
                       child: Text('${state.entity.data![index].title}',style: TextStyle(
                         color: Colors.white,
                         fontWeight: FontWeight.bold,
                         fontSize: 18.sp
                       ),),
                     ),) ,);
                 },),
             )):(state is GetPrayersFailed)?Center(child: Column(children: [
               Text('${state.message}'),
               IconButton(onPressed: (){
                 context.read<GetPrayersBloc>().add(GetPrayers());
               }, icon: Icon(Icons.download_for_offline_outlined))
             ],),):
             Center();
           },
         ),),
SizedBox(height: 10.h,),
         Container(
           height: 50.h,
         width: 375.w,
         decoration: BoxDecoration(color: AppColors.fourthColor,
         borderRadius: BorderRadius.only(
           topLeft: Radius.circular(15),
           topRight: Radius.circular(15),
         ),
         ),
         )
       ],

     ),
   )]);
  }
  
}