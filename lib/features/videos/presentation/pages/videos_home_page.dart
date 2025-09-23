import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taibah/core/utils/constanst/app_colors.dart';
import 'package:taibah/features/videos/data/data_sources/remote/videos_remote_data_source.dart';
import 'package:taibah/features/videos/data/repositories/video_repository_impl.dart';
import 'package:taibah/features/videos/domain/use_cases/get_videos_use_case.dart';
import 'package:taibah/features/videos/presentation/manager/blocs/get_videos/get_videos_bloc.dart';
import 'package:taibah/features/videos/presentation/pages/youtube_video_player_page.dart';
import 'package:url_launcher/url_launcher.dart';

class VideosHomePage extends StatefulWidget{
  @override
  State<StatefulWidget> createState() {
   return _VideosHomePage();
  }

}

class _VideosHomePage extends State<VideosHomePage>{
  int item = 0;
  @override
  Widget build(BuildContext context) {
   return  Scaffold(
     appBar:  AppBar(

     ),
     body:SingleChildScrollView(child:  Container(
       height: 750.h,
       width: 375.h,
       alignment: Alignment.center,
       padding: EdgeInsets.all(15.dg),
       child: BlocProvider(create: (_){
         return GetVideosBloc(useCase: GetVideosUseCase(repository: VideoRepositoryImpl(remoteDataSource:
         VideosRemoteDataSourceWithDio(dio: Dio()))))..add(GetVideos());
       },
         child: BlocConsumer<GetVideosBloc,GetVideosState>(builder: (context,state){
           return (state is GetVideosLoading)?
           const Center(child: CircularProgressIndicator(color: AppColors.primary,),):
           (state is GetVideosSuccess)?
           Column(
             mainAxisAlignment: MainAxisAlignment.spaceAround,
             children: [
               Row(
                 mainAxisAlignment: MainAxisAlignment.spaceAround,
                 children: [
                   Container(
                     width: 100.w,
                     height: 40.h,
                     decoration: BoxDecoration(
                       color: AppColors.fourthColor,
                     ),
                     child:    TextButton(onPressed: (){
                       setState(() {
                         item=0;
                       });
                     }, child: Text('تعليمي',style:
                     TextStyle(color: (item==0)?AppColors.primary:Colors.white,fontWeight: FontWeight.bold,fontSize: 16.sp),)),
                   ),

                   Container(
                     width: 100.w,
                     height: 40.h,
                     decoration: BoxDecoration(
                       color:AppColors.fourthColor,
                     ),
                     child:   TextButton(onPressed: (){
                       setState(() {
                         item = 1;
                       });
                     }, child: Text('وثائقي',style:
                     TextStyle(color: (item==1)?AppColors.primary:Colors.white,fontWeight: FontWeight.bold,fontSize: 16.sp))),
                   ),


                 ],),
               (item==0)? Container(
                 height: 500.h,
                 child:  ListView.builder(
                     itemCount: state.entity.videosEducational!.length,
                     itemBuilder: (context,index){
                       return Padding(padding: EdgeInsets.symmetric(vertical: 10.dg),
                         child:Container(
                           decoration: BoxDecoration(
                             color: AppColors.fourthColor,
                             borderRadius: BorderRadius.circular(15),
                           ),
                           width: 300.w,
                           height: 150.h,
                           child: Column(
                             mainAxisAlignment: MainAxisAlignment.spaceAround,
                             children: [
                               Text('${state.entity.videosEducational![index].title}',
                                 style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,
                                 fontSize: 20.sp),),
                               Row(
                                 mainAxisAlignment: MainAxisAlignment.spaceAround,
                                 children: [
                                   TextButton(onPressed: (){
                                     Navigator.push(context, MaterialPageRoute(builder: (context)
                                     =>YoutubeVideoPlayerPage(url: state.entity.videosEducational![index].videoPath!,

                                       title: state.entity.videosEducational![index].title!,)));
                                   }, child: Text('تشغيل', style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 18.sp),)),
                                   TextButton(onPressed: (){
                                     launchUrl(Uri.parse('${state.entity.videosEducational![index].videoPath}'));
                                   }, child: Text('تشغيل في يوتيوب', style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 18.sp),)),

                                 ],
                               )
                             ],),
                         ) ,);
                     }),
               ):
               Container(
                 height: 500.h,
                 child:  ListView.builder(
                     itemCount: state.entity.videosDocumentary!.length,
                     itemBuilder: (context,index){
                       return Padding(padding: EdgeInsets.symmetric(vertical: 10.dg),
                         child:Container(
                           decoration: BoxDecoration(
                             color: AppColors.fourthColor,
                             borderRadius: BorderRadius.circular(15),
                           ),
                           width: 300.w,
                           height: 150.h,
                           child: Column(
                             mainAxisAlignment: MainAxisAlignment.spaceAround,
                             children: [
                               Text('${state.entity.videosDocumentary![index].title}',
                                 style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 20.sp),),
                               Row(
                                 mainAxisAlignment: MainAxisAlignment.spaceAround,
                                 children: [
                                   TextButton(onPressed: (){
                                     Navigator.push(context, MaterialPageRoute(builder: (context)
                                     =>YoutubeVideoPlayerPage(url: state.entity.videosDocumentary![index].videoPath!,
                                       title: state.entity.videosDocumentary![index].title!,)));
                                   }, child: Text('تشغيل', style: TextStyle(color: Colors.white,fontSize: 18.sp,fontWeight: FontWeight.bold),)),
                                   TextButton(onPressed: (){
                                     launchUrl(Uri.parse('${state.entity.videosDocumentary![index].videoPath}'));
                                   }, child: Text('تشغيل في يوتيوب', style: TextStyle(color: Colors.white,fontSize: 18.sp,fontWeight: FontWeight.bold),)),

                                 ],
                               )
                             ],),
                         ) ,);
                     }),
               )

             ],)
               :Center();
         },

             listener: (context,state){}),),
     ),),
   );
  }

}