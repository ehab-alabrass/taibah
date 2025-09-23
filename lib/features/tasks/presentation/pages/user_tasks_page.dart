import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taibah/core/navigator_utils.dart';
import 'package:taibah/core/utils/constanst/app_colors.dart';
import 'package:taibah/features/tasks/data/data_sources/remote/task_remote_data_source.dart';
import 'package:taibah/features/tasks/data/repositories/task_repository_impl.dart';
import 'package:taibah/features/tasks/domain/use_cases/done_task_use_case.dart';
import 'package:taibah/features/tasks/domain/use_cases/get_user_tasks_use_case.dart';
import 'package:taibah/features/tasks/presentation/manager/blocs/done_task/done_task_bloc.dart';
import 'package:taibah/features/tasks/presentation/manager/blocs/get_user_tasks/get_user_tasks_bloc.dart';

import '../../../trips/data/data_sources/remote/request_remote_data_source.dart';
import '../../../trips/data/repositories/request_repository_impl.dart';
import '../../../trips/domain/use_cases/has_request_use_case.dart';
import '../../../trips/presentation/manager/blocs/has_request/has_request_bloc.dart';

class UserTasksPage extends StatefulWidget{
  @override
  State<StatefulWidget> createState() {
   return _UserTasksPage();
  }

}

class _UserTasksPage extends State<UserTasksPage>{
  @override
  Widget build(BuildContext context) {
   return Scaffold(
     appBar: AppBar(
       leading: IconButton(onPressed: (){
         pop(context);
       },icon:Icon(Icons.arrow_back,color: AppColors.primary,) ,),
       backgroundColor: AppColors.fourthColor,
     ),
     body: Column(children: [
       Expanded(child: Container(
         child:
     BlocProvider(create: (_){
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
         BlocProvider(create: (_){
           return GetUserTasksBloc(useCase: GetUserTasksUseCase(repository: TaskRepositoryImpl(remoteDataSource:
           TaskRemoteDataSourceWithDio(dio: Dio()))))..add(GetUserTasks());
         },
           child: BlocConsumer<GetUserTasksBloc,GetUserTasksState>(
               builder: (context,stateGet){
                 return (stateGet is GetUserTasksLoading)?
                 Center(child: CircularProgressIndicator(),):
                 (stateGet is GetUserTasksSuccess)?
                 BlocProvider(create: (_){
                   return DoneTaskBloc(useCase: DoneTaskUseCase(repository: TaskRepositoryImpl(remoteDataSource:
                   TaskRemoteDataSourceWithDio(dio: Dio()))));
                 },child: BlocConsumer<DoneTaskBloc,DoneTaskState>(
                   listener: (context,state){
                     if(state is DoneTaskSuccess){
                       context.read<GetUserTasksBloc>().add(GetUserTasks());

                     }
                   },
                   builder: (context,state){
                     return  Container(
                       padding: EdgeInsets.symmetric(vertical: 10.dg),
                       height: 500.h,
                       alignment: Alignment.center,
                       decoration: BoxDecoration(
                         // border: Border.all(color: Colors.black)
                       ),
                       child:  ListView.separated(
                           itemBuilder: (context,index){
                             return Container(
                               alignment: Alignment.center,
                               decoration: BoxDecoration(
                                 // border: Border.all(color: Colors.black)
                               ),
                               child:  Row(
                                 mainAxisAlignment: MainAxisAlignment.spaceAround,
                                 children: [
                                   IconButton(onPressed: (){
                                     if(stateGet.entity.tasks![index].status!.first.status==0){
                                       context.read<DoneTaskBloc>().add(DoneTask(taskID: stateGet.entity.tasks![index].id!));
                                     }
                                   }, icon: (stateGet.entity.tasks![index].status!.first.status==0)
                                       ?Icon(Icons.check_box_outline_blank):
                                   Icon(Icons.check_box)
                                   ),
                                   Text('${stateGet.entity.tasks![index].content}',
                                     style: TextStyle(color: Colors.black),
                                   )
                                 ],),
                             );
                           },
                           separatorBuilder: (context,index){
                             return Divider(
                               color: Colors.black,
                               thickness: 1.2,
                             );
                           },
                           itemCount:stateGet.entity.tasks!.length ),
                     ) ;
                   },
                 ),):
                 Center();
               },

               listener: (context,stateGet){}),
         ):
         Center(child: Text('طلبك مرفوض راجع الطلب',style:
         TextStyle(color: AppColors.primary,fontSize: 25.sp,
           fontWeight: FontWeight.bold,
         ),),):
         const Center()
         ;


       }
       , listener: (context,state){}),)




       )),
       Container(
         height: 50.h,
         decoration: BoxDecoration(
           color: AppColors.fourthColor
         ),
       ),
     ],),
   );
  }

}

/*
*   Container(
                       height: 500.h,
                       alignment: Alignment.center,
                       decoration: BoxDecoration(
                           border: Border.all(color: Colors.black)
                       ),
                       child:  ListView.separated(
                           itemBuilder: (context,index){
                             return Row(
                               mainAxisAlignment: MainAxisAlignment.spaceAround,
                               children: [
                                 IconButton(onPressed: (){
                                   context.read<DoneTaskBloc>().add(DoneTask(taskID: stateGet.entity.tasks![index].id!));
                                 }, icon: (stateGet.entity.tasks![index].status!.first.status==0)
                                     ?Icon(Icons.check_box_outline_blank):
                                 Icon(Icons.check_box)
                                 ),
                                 Text('${stateGet.entity.tasks![index].content}',
                                   style: TextStyle(color: Colors.black),
                                 )
                               ],);
                           },
                           separatorBuilder: (context,index){
                             return Divider(
                               color: Colors.black,
                               thickness: 1.2,
                             );
                           },
                           itemCount:stateGet.entity.tasks!.length ),
                     )*/