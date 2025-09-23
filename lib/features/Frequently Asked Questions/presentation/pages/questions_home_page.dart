import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taibah/core/utils/constanst/app_colors.dart';


import '../../data/data_sources/remote/question_remote_data_source.dart';
import '../../data/repositories/question_repository_impl.dart';
import '../../domain/use_cases/get_questions_use_case.dart';
import '../manager/blocs/get_questions/get_questions_bloc.dart';


class QuestionsHomePage extends StatelessWidget{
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
        title: Text('الأسئلة الشائعة'),
        centerTitle: true,

      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          SizedBox(height: 10.h,),
          BlocProvider(create: (_){
            return GetQuestionsBloc(useCase: GetQuestionsUseCase(repository: QuestionRepositoryImpl(remoteDataSource:
            QuestionRemoteDataSourceWithDio(dio: Dio()))))..add(GetQuestions());
          },
            child: BlocConsumer<GetQuestionsBloc,GetQuestionsState>(
              listener: (_,state){},
              builder: (context,state){
                return (state is GetQuestionsLoading)?
                CircularProgressIndicator(color: AppColors.accent,):
                (state is GetQuestionsSuccess)?
                Expanded(
                    child: Container(

                      child: ListView.builder(
                        itemCount: state.entity.data!.length,
                        itemBuilder: (context,index){
                          return Padding(padding: EdgeInsets.symmetric(vertical: 10.dm,horizontal: 25.dm),
                            child:GestureDetector(
                              onTap: (){

                              },
                              child:Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                Container(
                                  width: 350.w,
                                  height: 30.h,
                                  alignment: Alignment.centerRight,
                                  padding: EdgeInsets.all(5),

                                  decoration: BoxDecoration(
                                    border: Border.all(color: AppColors.itemTow),
                                    borderRadius: BorderRadius.all(Radius.circular(5)),
                                    color: Colors.white,
                                  ),
                                  child: Text('${state.entity.data![index].question}'),
                                ),
                                SizedBox(height: 1.h,),
                                Container(
                                  width: 300.w,
                                  height: 50.h,
                                  padding: EdgeInsets.all(5),
                                  alignment: Alignment.centerRight,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.all(Radius.circular(5)),
                                    color: AppColors.fourthColor,
                                  ),
                                  child: Text('${state.entity.data![index].answer}'),
                                )
                              ],),) ,);
                        },),
                    )):(state is GetQuestionsFailed)?Center(child: Text('${state.message}'),):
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