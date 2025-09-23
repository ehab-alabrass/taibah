import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taibah/core/utils/constanst/app_colors.dart';
import 'package:taibah/features/tasks/data/data_sources/remote/task_remote_data_source.dart';
import 'package:taibah/features/tasks/data/repositories/task_repository_impl.dart';
import 'package:taibah/features/tasks/domain/use_cases/add_task_use_case.dart';
import 'package:taibah/features/tasks/presentation/manager/blocs/add_task/add_task_bloc.dart';
import 'package:taibah/features/tasks/presentation/widgets/add_task_form.dart';

class AddTaskPage extends StatefulWidget{
  @override
  State<StatefulWidget> createState() {
   return _AddTaskPage();
  }

}

class _AddTaskPage extends State<AddTaskPage>{
  final formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
   return Scaffold(
     appBar: AppBar(
       title: Text(''),
       centerTitle: true,
       backgroundColor: AppColors.fourthColor,
     ),
     body: BlocProvider(create: (_){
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
                     backgroundColor: AppColors.primary),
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
     }, listener: (context,state){}),),
   );
  }

}