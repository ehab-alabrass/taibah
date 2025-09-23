import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taibah/features/auth/data/data_sources/local/auth_local_data_source.dart';
import 'package:taibah/features/auth/presentation/pages/register_screen.dart';
import '../../../../core/utils/constanst/app_colors.dart';
import '../../../../core/utils/home/screens/home_page.dart';
import '../../../../main.dart';
import '../../../home/presentation/pages/home_page_guide.dart';
import '../../data/data_sources/remote/auth_remote_data_source.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/use_cases/login_use_case.dart';
import '../manager/blocs/login/login_bloc.dart';
import '../widgets/login_form.dart';
class LoginScreen extends StatefulWidget{
  @override
  State<StatefulWidget> createState() {
    return _LoginScreen();
  }

}
class _LoginScreen extends State<LoginScreen>{
  final formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
  return
    Container(
      decoration: BoxDecoration(
      image: DecorationImage(
      image:
      AssetImage('assets/images/kabah.jpg'), // Your background image
    fit: BoxFit.cover,
    // colorFilter: ColorFilter.mode(
    // Colors.white.withOpacity(0.6), // Adjust opacity here
    // BlendMode.darken,
    // ), // Cover entire background
    ),
    ),
    child: Scaffold(
      backgroundColor: Colors.grey.withOpacity(0.1),
      body: Center(
        child: Container(
        padding: EdgeInsets.symmetric(vertical: 50.h, horizontal: 15.w),
        alignment: Alignment.bottomCenter,
        width: 350.w,
        height: 450.h,
        child:     BlocProvider(create: (_) {
        return LoginBloc(
            useCase: LoginUseCase(
                repository: AuthRepositoryImpl(
                    remoteDataSource:
                    AuthRemoteDataSourceWithDio(dio: Dio()),
                localDataSource: AuthLocalDataSourceUsingSharedPreferences()
                )));
      },
        child: BlocConsumer<LoginBloc,LoginState>( listener: (_,state){
          if(state is LoginSuccess){

            if(state.entity.data!.user!.role=='user'){
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (context) => HomePage()),
                  (Route<dynamic> route) => false,
            );
          }else {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (context) => HomePageGuide()),
                    (Route<dynamic> route) => false,
              );
            }
          }

        },builder: (context,state){
          return Column(children: [
            LoginForm(formKey: formKey,
                onChanged: (value){
                  setState(() {
                    context.read<LoginBloc>().param = value;
                  });
                }, param: context.read<LoginBloc>().param),
            SizedBox(
              height: 25.h,
            ),
            TextButton(
                style: TextButton.styleFrom(
                    backgroundColor: AppColors.fourthColor,
                    minimumSize: Size(290.w, 50.h)),
                onPressed: () {

                  bool isValid = formKey.currentState!.validate();
                  if (isValid) {
                    context.read<LoginBloc>().add(DoLogin(
                        param: context.read<LoginBloc>().param));
                  }
                },
                child: (state is LoginLoading)
                    ? const CircularProgressIndicator()
                    : const Text(
                  'تسجيل الدخول',
                  style:
                  TextStyle(color: AppColors.textPrimary
                  ,
                  fontWeight: FontWeight.bold),
                )),
            SizedBox(
              height: 10.h,
            ),
            Center(
              child: TextButton(

          // style: TextButton.styleFrom(backgroundColor: AppColors.fourthColor,fixedSize: Size(180.w, 20.h)),
                onPressed: (){
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>RegisterScreen()));
              },child:  Text(
                'إنشاء حساب ؟',
                style: TextStyle(
                    fontSize: 18.sp,
                    decoration: TextDecoration.underline,
                    decorationColor: AppColors.textPrimary,
                    decorationThickness: 2.sp,
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.bold),
              ),),
            ),
          ],);
        },),),
          ),)
    ) ,
    );


  }

}