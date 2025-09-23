import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taibah/core/utils/constanst/app_colors.dart';
import 'package:taibah/features/auth/data/data_sources/local/auth_local_data_source.dart';
import 'package:taibah/features/auth/data/data_sources/remote/auth_remote_data_source.dart';
import 'package:taibah/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:taibah/features/auth/domain/use_cases/register_use_case.dart';
import 'package:taibah/features/auth/presentation/manager/blocs/register/register_bloc.dart';
import 'package:taibah/features/auth/presentation/pages/login_screen.dart';
import 'package:taibah/features/auth/presentation/widgets/register_form.dart';

import '../../../../core/utils/home/screens/home_page.dart';

class RegisterScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _RegisterScreen();
  }
}

class _RegisterScreen extends State<RegisterScreen> {
  final formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image:
              AssetImage('assets/images/kabah.jpg'), // Your background image
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            Colors.white.withOpacity(0.1), // Adjust opacity here
            BlendMode.darken,
          ), // Cover entire background
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.grey.withOpacity(0.3),
        body: Center(
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 50.h, horizontal: 15.w),
            alignment: Alignment.center,
            width: 350.w,
            height: 700.h,
            child: BlocProvider(
              create: (_) {
                return RegisterBloc(
                    useCase: RegisterUseCase(
                        repository: AuthRepositoryImpl(
                            remoteDataSource:
                                AuthRemoteDataSourceWithDio(dio: Dio()),
                        localDataSource: AuthLocalDataSourceUsingSharedPreferences())));
              },
              child: BlocConsumer<RegisterBloc, RegisterState>(
                listener: (_, state) {
                  if(state is RegisterSuccess){
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(builder: (context) => HomePage()),
                          (Route<dynamic> route) => false,
                    );
                  }
                },
                builder: (context, state) {
                  return SingleChildScrollView(
                      child: Column(
                    children: [
                      RegisterForm(
                          formKey: formKey,
                          onChanged: (value) {
                            setState(() {
                              context.read<RegisterBloc>().param = value;
                            });
                          },
                          param: context.read<RegisterBloc>().param),
                      SizedBox(
                        height: 25.h,
                      ),
                      TextButton(
                          style: TextButton.styleFrom(
                              backgroundColor: AppColors.fourthColor,
                              minimumSize: Size(290.w, 50.h)),
                          onPressed: () {
                            log('${context.read<RegisterBloc>().param.firstName}\n'
                                '${context.read<RegisterBloc>().param.lastName}\n'
                                '${context.read<RegisterBloc>().param.phone}\n'
                                '${context.read<RegisterBloc>().param.email}\n'
                                '${context.read<RegisterBloc>().param.password}\n'
                                '${context.read<RegisterBloc>().param.cPassword}\n');
                            bool isValid = formKey.currentState!.validate();
                            if (isValid) {
                              context.read<RegisterBloc>().add(DoRegister(
                                  param: context.read<RegisterBloc>().param));
                            }
                          },
                          child: (state is RegisterLoading)
                              ? CircularProgressIndicator()
                              : const Text(
                                  'إنشاء حساب',
                                  style:
                                      TextStyle(color: AppColors.textPrimary,fontWeight: FontWeight.bold),
                                )),
                      SizedBox(
                        height: 10.h,
                      ),
                      Center(
                        child: TextButton(
                        // style: TextButton.styleFrom(backgroundColor: AppColors.fourthColor,fixedSize: Size(180.w, 20.h))
                        onPressed: (){
                          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
                        },child:  Text(
                          'لديك حساب ؟',
                          style: TextStyle(
                            fontSize: 18.sp,
                              decoration: TextDecoration.underline,
                              decorationColor: AppColors.textPrimary,
                              decorationThickness: 2.sp,
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.bold),
                        ),),
                      ),
                    ],
                  ));
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
