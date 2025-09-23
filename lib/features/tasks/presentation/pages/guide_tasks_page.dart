import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:taibah/core/navigator_utils.dart';
import 'package:taibah/core/utils/constanst/app_colors.dart';
import 'package:taibah/features/tasks/presentation/pages/add_task_page.dart';

import '../../data/data_sources/remote/task_remote_data_source.dart';
import '../../data/repositories/task_repository_impl.dart';
import '../../domain/use_cases/add_task_use_case.dart';
import '../../domain/use_cases/get_guide_tasks_use_case.dart';
import '../manager/blocs/add_task/add_task_bloc.dart';
import '../manager/blocs/get_guide_tasks/get_guide_tasks_bloc.dart';
import '../widgets/add_task_form.dart';

class GuideTasksPage extends StatefulWidget{
  @override
  State<StatefulWidget> createState() {
   return _GuideTasksPage();
  }

}

class _GuideTasksPage extends State<GuideTasksPage>{
  bool isAdd = false;
  final formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (_){
        return GetGuideTasksBloc(useCase: GetGuideTasksUseCase(repository: TaskRepositoryImpl(remoteDataSource:
        TaskRemoteDataSourceWithDio(dio: Dio()))))..add(GetGuideTasks());
      },
        child: BlocConsumer<GetGuideTasksBloc,GetGuideTasksState>(
            builder: (context,stateGet){

              return
                Scaffold(
                  appBar: AppBar(
                    backgroundColor: AppColors.fourthColor,
                  ),
                  body: Column(children: [
                    Expanded(child: Container(
                        child:(stateGet is GetGuideTasksLoading)?
                        Center(child: CircularProgressIndicator(),):
                        (stateGet is GetGuideTasksSuccess)?
                        Container(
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
                                      TextButton(
                                          style:TextButton.styleFrom(
                                            backgroundColor: AppColors.fourthColor,
                                            fixedSize: Size(80.w, 20.h)
                                          ),
                                          onPressed: (){
                                        showDialog(context: context, builder: (context){
                                          return AlertDialog(
                                            title: Text(''),
                                            content: Container(
                                              width: 350.w,
                                              height: 550.h,
                                              alignment: Alignment.center,
                                              child: ListView.separated(
                                                  itemBuilder: (context,index2){
                                                    return  Container(
                                                      alignment: Alignment.center,
                                                      decoration: BoxDecoration(
                                                        // border: Border.all(color: Colors.black)
                                                      ),
                                                      child:  Row(
                                                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                                                        children: [


                                                          (stateGet.entity.task![index].status![index2].status==1)?
                                                          Icon(Icons.check):
                                                          SizedBox.shrink(),
                                                          Text('${stateGet.entity.task![index].status![index2].user!.getFullName()}',
                                                            style: TextStyle(color: Colors.black),
                                                          ),
                                                        ],),
                                                    );
                                                  },
                                                  separatorBuilder: (context,index2){
                                                    return Divider();
                                                  },
                                                  itemCount: stateGet.entity.task![index].status!.length),
                                            ),
                                            actions: [
                                              IconButton(onPressed: (){
                                                Navigator.of(context).pop();
                                              }, icon: Icon(Icons.cancel)),
                                            ],
                                          );
                                        });

                                      }, child:
                                      Text('المنجزين',style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.bold
                                      ),)
                                      ),
                                      Text('${stateGet.entity.task![index].content}',
                                style: TextStyle(
                                color: Colors.black,
                                fontSize: 18.sp,
                                fontWeight: FontWeight.bold
                                ),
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
                              itemCount:stateGet.entity.task!.length ),
                        ):
                        Center()




                    )),
                    Container(
                      height: 50.h,
                      decoration: BoxDecoration(
                          color: AppColors.fourthColor
                      ),
                    ),
                  ],),
                  floatingActionButton: FloatingActionButton(onPressed: (){
                    // Navigator.push(context, MaterialPageRoute(builder: (context)=>AddTaskPage()));
                    showDialog(context: context,
                        builder: (_){
                      return AlertDialog(
                        title: Text('إضافة مهمة ',style: TextStyle(
                            color: AppColors.fourthColor,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold
                        ),),
                        content: Container(
                          width: 350.w,
                          height: 200.h,
                          alignment: Alignment.center,
                          child: BlocProvider(create: (_){
                            return AddTaskBloc(useCase: AddTaskUseCase(repository: TaskRepositoryImpl(remoteDataSource:
                            TaskRemoteDataSourceWithDio(dio: Dio())
                            )));
                          },
                            child: BlocConsumer<AddTaskBloc,AddTaskState>(builder: (context,state){
                              return Container(
                                width: 375.w,
                                alignment: Alignment.center,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    AddTaskForm(
                                        onChanged: (value){
                                          setState(() {
                                            context.read<AddTaskBloc>().param = value;
                                          });
                                        },
                                        param: context.read<AddTaskBloc>().param,
                                        formKey: formKey),
                                    TextButton(
                                        style: TextButton.styleFrom(fixedSize: Size(100.w, 30.h),
                                            backgroundColor: AppColors.fourthColor),
                                        onPressed: (){
                                          bool isValid = formKey.currentState!.validate();
                                          if(isValid){

                                            context.read<AddTaskBloc>().add(AddTask());

                                          }
                                        }, child:(state is AddTaskLoading)?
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
                              if(state is AddTaskSuccess){

                                log('success ad task');
                                context.read<GetGuideTasksBloc>().add(GetGuideTasks());
                                Navigator.of(context).pop();


                              }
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
                    backgroundColor: AppColors.fourthColor,

                    child: Icon(Icons.add_task,color: Colors.white,),),
                  floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,

                );

            },

            listener: (context,stateGet){

            }),
      );


  }

}

/*
*  return (stateGet is GetGuideTasksLoading)?
                    Center(child: CircularProgressIndicator(),):
                    (stateGet is GetGuideTasksSuccess)?
                    Container(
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
                                  TextButton(onPressed: (){
                                    showDialog(context: context, builder: (context){
                                      return AlertDialog(
                                        title: Text(''),
                                        content: Container(
                                          width: 350.w,
                                          height: 550.h,
                                          alignment: Alignment.center,
                                          child: ListView.separated(
                                              itemBuilder: (context,index2){
                                                return  Container(
                                                  alignment: Alignment.center,
                                                  decoration: BoxDecoration(
                                                    // border: Border.all(color: Colors.black)
                                                  ),
                                                  child:  Row(
                                                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                                                    children: [


                                                      (stateGet.entity.task![index].status![index2].status==1)?
                                                      Icon(Icons.check):
                                                      SizedBox.shrink(),
                                                      Text('${stateGet.entity.task![index].status![index2].user!.getFullName()}',
                                                        style: TextStyle(color: Colors.black),
                                                      ),
                                                    ],),
                                                );
                                              },
                                              separatorBuilder: (context,index2){
                                                return Divider();
                                              },
                                              itemCount: stateGet.entity.task![index].status!.length),
                                        ),
                                        actions: [
                                          IconButton(onPressed: (){
                                            Navigator.of(context).pop();
                                          }, icon: Icon(Icons.cancel)),
                                        ],
                                      );
                                    });

                                  }, child:
                                  Text('المنجزين')
                                  ),
                                  Text('${stateGet.entity.task![index].content}',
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
                          itemCount:stateGet.entity.task!.length ),
                    ):
                    Center();*/