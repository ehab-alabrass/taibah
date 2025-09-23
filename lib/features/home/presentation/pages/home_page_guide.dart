import 'package:dio/dio.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taibah/core/utils/constanst/app_colors.dart';
import 'package:taibah/features/My%20campaign/data/data_sources/remote/campaign_remote_data_source.dart';
import 'package:taibah/features/My%20campaign/data/repositories/campaign_repository_impl.dart';
import 'package:taibah/features/My%20campaign/domain/use_cases/is_guide_use_case.dart';
import 'package:taibah/features/My%20campaign/presentation/manager/blocs/is_guide/is_guide_bloc.dart';
import 'package:taibah/features/chat/presentation/pages/chat_home_page.dart';
import 'package:taibah/features/tasks/presentation/pages/guide_tasks_page.dart';
import 'package:taibah/features/track/presentation/pages/guide_location_home_page.dart';

import '../../../Circumambulation system/presentation/pages/circumambulation_home_page.dart';
import '../../../Frequently Asked Questions/presentation/pages/questions_home_page.dart';
import '../../../Hajj rituals/presentation/pages/hajj_types_page.dart';
import '../../../Hajj rituals/presentation/pages/omra_page.dart';
import '../../../My campaign/presentation/pages/guide_campaign_page.dart';
import '../../../auth/data/data_sources/local/auth_local_data_source.dart';
import '../../../auth/data/data_sources/remote/auth_remote_data_source.dart';
import '../../../auth/data/repositories/auth_repository_impl.dart';
import '../../../auth/domain/use_cases/logout_use_case.dart';
import '../../../auth/presentation/manager/blocs/logout/logout_bloc.dart';
import '../../../auth/presentation/pages/login_screen.dart';
import '../../../contact/presentation/pages/contact_us_home_page.dart';
import '../../../contact/presentation/pages/follow_us_home_page.dart';
import '../../../health/presentaion/pages/health_type_page.dart';
import '../../../prayers/presentation/pages/prayers_home_page.dart';
import '../../../track/presentation/pages/haram_guide_home_page.dart';
import '../../../trips/presentation/pages/hotels.dart';
import '../../../videos/presentation/pages/videos_home_page.dart';

class HomePageGuide extends StatelessWidget {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Image.asset(
            'assets/images/background.jpg',
            fit: BoxFit.fill,
          ),
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          key: _scaffoldKey,
          drawer: Drawer(
              backgroundColor: AppColors.fourthColor,
              child: Container(
                  padding: EdgeInsets.all(15),
                  child: ListView(
                    padding: EdgeInsets.all(10.dm),
                    children: [
                      const DrawerHeader(
                          child: CircleAvatar(
                            backgroundImage: AssetImage('assets/images/photo.jpg'),
                          )),
                      ListTile(
                        leading: Icon(
                          Icons.home,
                          color: AppColors.primary,
                        ),
                        contentPadding: EdgeInsets.only(left: 100.w),
                        title: Text('الرئيسية',
                            style: TextStyle(
                                fontSize: 20.sp, color: Colors.white)),
                        onTap: () {
                          Navigator.pop(context);
                        },
                      ),
                      ListTile(
                        leading: Icon(
                          Icons.hotel,
                          color: AppColors.primary,
                        ),
                        contentPadding: EdgeInsets.only(left: 100.w),
                        title: Text('الفنادق',
                            style: TextStyle(
                                fontSize: 20.sp, color: Colors.white)),
                        onTap: () {
                          Navigator.pop(context);
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                  const HotelsContentPage()));
                        },
                      ),
                      ListTile(
                        leading: Icon(Icons.mosque_outlined,
                            color: AppColors.primary),
                        contentPadding: EdgeInsets.only(left: 80.w),
                        title: Text('مناسك الحج',
                            style: TextStyle(
                                fontSize: 20.sp, color: Colors.white)),
                        onTap: () {
                          Navigator.pop(context);
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => HajjTypesPage()));
                        },
                      ),
                      ListTile(
                        leading:
                        Icon(Icons.person, color: AppColors.primary),
                        contentPadding: EdgeInsets.only(left: 70.w),
                        title: Text('مناسك العمرة',
                            style: TextStyle(
                                fontSize: 20.sp, color: Colors.white)),
                        onTap: () {
                          Navigator.pop(context);
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => OmraPage()));
                        },
                      ),
                      ListTile(
                        leading:
                        Icon(Icons.menu_book, color: AppColors.primary),
                        contentPadding: EdgeInsets.only(left: 100.w),
                        title: Text('الأدعية',
                            style: TextStyle(
                                fontSize: 20.sp, color: Colors.white)),
                        onTap: () {
                          Navigator.pop(context);
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => PrayersHomePage()));
                        },
                      ),
                      ListTile(
                        leading: Icon(Icons.rotate_90_degrees_ccw,
                            color: AppColors.primary),
                        contentPadding: EdgeInsets.only(left: 100.w),
                        title: Text(
                          'التطويف',
                          style:
                          TextStyle(fontSize: 20.sp, color: Colors.white),
                        ),
                        onTap: () {
                          Navigator.pop(context);
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      CircumambulationHomePage()));
                        },
                      ),
                      ListTile(
                        leading: Icon(Icons.video_collection,
                            color: AppColors.primary),
                        contentPadding: EdgeInsets.only(left: 100.w),
                        title: Text('المرئيات',
                            style: TextStyle(
                                fontSize: 20.sp, color: Colors.white)),
                        onTap: () {
                          Navigator.pop(context);
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => VideosHomePage()));
                        },
                      ),
                      ListTile(
                        leading: Icon(Icons.directions_run,
                            color: AppColors.primary),
                        contentPadding: EdgeInsets.only(left: 80.w),
                        title: Text('دليل الحرم',
                            style: TextStyle(
                                fontSize: 20.sp, color: Colors.white)),
                        onTap: () {
                          Navigator.pop(context);
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => HaramGuideHomePage()));
                        },
                      ),
                      ListTile(
                        leading: Icon(Icons.mosque_sharp,
                            color: AppColors.primary),
                        contentPadding: EdgeInsets.only(left: 60.w),
                        title: Text('مواقيت الصلاة',
                            style: TextStyle(
                                fontSize: 20.sp, color: Colors.white)),
                        onTap: () {
                          Navigator.pop(context);
                        },
                      ),
                      ListTile(
                        leading: Icon(Icons.local_hospital,
                            color: AppColors.primary),
                        contentPadding: EdgeInsets.only(left: 100.w),
                        title: Text('الصحة',
                            style: TextStyle(
                                fontSize: 20.sp, color: Colors.white)),
                        onTap: () {
                          Navigator.pop(context);
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => HealthTypePage()));
                        },
                      ),
                      ListTile(
                        leading: Icon(Icons.question_mark,
                            color: AppColors.primary),
                        contentPadding: EdgeInsets.only(left: 60.w),
                        title: Text('الأسئلة الشائعة',
                            style: TextStyle(
                                fontSize: 20.sp, color: Colors.white)),
                        onTap: () {
                          Navigator.pop(context);
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => QuestionsHomePage()));
                        },
                      ),
                      ListTile(
                        leading: Icon(Icons.wifi, color: AppColors.primary),
                        contentPadding: EdgeInsets.only(left: 100.w),
                        title: Text('تتابعنا',
                            style: TextStyle(
                                fontSize: 20.sp, color: Colors.white)),
                        onTap: () {
                          Navigator.pop(context);
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => FollowUsHomePage()));
                        },
                      ),

                      ListTile(
                        leading: Icon(Icons.contact_mail_rounded,
                            color: AppColors.primary),
                        contentPadding: EdgeInsets.only(left: 60.w),
                        title: Text('تواصل معنا',
                            style: TextStyle(
                                fontSize: 20.sp, color: Colors.white)),
                        onTap: () {
                          Navigator.pop(context);
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => ContactUsHomePage()));
                        },
                      ),

                      BlocProvider(
                        create: (_) {
                          return LogoutBloc(
                              useCase: LogoutUseCase(
                                  repository: AuthRepositoryImpl(
                                      remoteDataSource:
                                      AuthRemoteDataSourceWithDio(
                                          dio: Dio()),
                                      localDataSource:
                                      AuthLocalDataSourceUsingSharedPreferences())));
                        },
                        child: BlocConsumer<LogoutBloc, LogoutState>(
                          listener: (context, logoutState) {
                            if (logoutState is LogoutSuccess) {
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => LoginScreen()),
                                    (Route<dynamic> route) => false,
                              );
                            }
                          },
                          builder: (context, logoutState) {
                            return ListTile(
                              leading: Icon(
                                Icons.logout,
                                color: AppColors.primary,
                              ),
                              contentPadding: EdgeInsets.only(left: 60.w),
                              title: (logoutState is LogoutLoading)
                                  ? const CircularProgressIndicator()
                                  : Text('تسجيل الخروج',
                                  style: TextStyle(
                                      fontSize: 20.sp,
                                      color: Colors.white)),
                              onTap: () {
                                context.read<LogoutBloc>().add(DoLogout());
                              },
                            );
                          },
                        ),
                      ),
                    ],
                  ))),
          drawerDragStartBehavior: DragStartBehavior.down,
          drawerEnableOpenDragGesture: true,
          appBar: AppBar(
            centerTitle: true,
            backgroundColor: AppColors.fourthColor,
            leading: IconButton(
                onPressed: () {
                  _scaffoldKey.currentState?.openDrawer();
                },
                icon: Icon(Icons.menu,color: AppColors.primary,)),
          ),
          body: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(
                    height: 50.h,
                  ),
                  Container(
                      height: 600.h,
                      alignment: Alignment.center,
                      child: Container(
                        height: 350.h,
                        child: BlocProvider(
                          create: (_) {
                            return IsGuideBloc(
                                useCase: IsGuideUseCase(
                                    repository: CampaignRepositoryImpl(
                                        remoteDataSource:
                                        CampaignRemoteDataSourceWithDio(
                                            dio: Dio()))))
                              ..add(IsGuide());
                          },
                          child: BlocConsumer<IsGuideBloc, IsGuideState>(
                              builder: (context, state) {
                                return (state is IsGuideLoading)
                                    ? Center(
                                  child: CircularProgressIndicator(),
                                )
                                    : (state is IsGuideSuccess)
                                    ? (state.entity.isGuide!)
                                    ? Column(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceAround,
                                  children: [
                                    Container(
                                      width: 300,
                                      height: 80,
                                      decoration: BoxDecoration(
                                        color: AppColors.fourthColor,
                                        border: Border.all(
                                            color: AppColors.primary),
                                        borderRadius:
                                        BorderRadius.circular(
                                            15.dg),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment
                                            .spaceAround,
                                        children: [
                                          TextButton(
                                            onPressed: () {
                                              Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                      builder:
                                                          (context) =>
                                                          GuideCampaignPage()));
                                            },
                                            child: Text(
                                              'حملتي',
                                              style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 20.sp,
                                                  fontWeight:
                                                  FontWeight
                                                      .bold),
                                            ),
                                          ),
                                          Icon(
                                            Icons.campaign,
                                            color: Colors.white,
                                            size: 40,
                                          ),
                                        ],
                                      ),
                                    ),
                                    // Container(
                                    //   width: 300,
                                    //   height: 80,
                                    //   decoration: BoxDecoration(
                                    //     color: AppColors.fourthColor,
                                    //     border: Border.all(color: AppColors.primary),
                                    //     borderRadius: BorderRadius.circular(15.dg),
                                    //   ),
                                    //   child: Row(
                                    //     mainAxisAlignment: MainAxisAlignment.spaceAround,
                                    //     children: [
                                    //       TextButton(onPressed: (){},child: Text('رحلتي',style:
                                    //       TextStyle(color: Colors.white,fontSize: 20.sp,fontWeight: FontWeight.bold),),),
                                    //       Icon(Icons.card_travel,color: Colors.white,size: 40,),
                                    //     ],
                                    //   ),
                                    // ),
                                    Container(
                                        width: 300,
                                        height: 80,
                                        decoration: BoxDecoration(
                                          color:
                                          AppColors.fourthColor,
                                          border: Border.all(
                                              color:
                                              AppColors.primary),
                                          borderRadius:
                                          BorderRadius.circular(
                                              15.dg),
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment
                                              .spaceAround,
                                          children: [
                                            TextButton(
                                              onPressed: () {
                                                Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder:
                                                            (context) =>
                                                            GuideLocationHomePage()));
                                              },
                                              child: Text(
                                                'نظام التتبع',
                                                style: TextStyle(
                                                    color:
                                                    Colors.white,
                                                    fontSize: 20.sp,
                                                    fontWeight:
                                                    FontWeight
                                                        .bold),
                                              ),
                                            ),
                                            Icon(
                                              Icons
                                                  .location_on_rounded,
                                              color: Colors.white,
                                              size: 40,
                                            )
                                          ],
                                        )),
                                    Container(
                                        width: 300,
                                        height: 80,
                                        decoration: BoxDecoration(
                                          color:
                                          AppColors.fourthColor,
                                          border: Border.all(
                                              color:
                                              AppColors.primary),
                                          borderRadius:
                                          BorderRadius.circular(
                                              15.dg),
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment
                                              .spaceAround,
                                          children: [
                                            TextButton(
                                              onPressed: () {
                                                Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder:
                                                            (context) =>
                                                            ChatHomePage()));
                                              },
                                              child: Text(
                                                'المحادثة',
                                                style: TextStyle(
                                                    color:
                                                    Colors.white,
                                                    fontSize: 20.sp,
                                                    fontWeight:
                                                    FontWeight
                                                        .bold),
                                              ),
                                            ),
                                            Icon(
                                              Icons.chat,
                                              color: Colors.white,
                                              size: 40,
                                            ),
                                          ],
                                        )),
                                    Container(
                                        width: 300,
                                        height: 80,
                                        decoration: BoxDecoration(
                                          color:
                                          AppColors.fourthColor,
                                          border: Border.all(
                                              color:
                                              AppColors.primary),
                                          borderRadius:
                                          BorderRadius.circular(
                                              15.dg),
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment
                                              .spaceAround,
                                          children: [
                                            TextButton(
                                              onPressed: () {
                                                Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder:
                                                            (context) =>
                                                            GuideTasksPage()));
                                              },
                                              child: Text(
                                                'المهام اليومية',
                                                style: TextStyle(
                                                    color:
                                                    Colors.white,
                                                    fontSize: 20.sp,
                                                    fontWeight:
                                                    FontWeight
                                                        .bold),
                                              ),
                                            ),
                                            Icon(
                                              Icons.task,
                                              color: Colors.white,
                                              size: 40,
                                            ),
                                          ],
                                        )),
                                  ],
                                )
                                    : Center(
                                  child: TextButton(
                                      style: TextButton.styleFrom(
                                        backgroundColor:
                                        AppColors.primary,
                                        fixedSize: Size(100.w, 30.h),
                                      ),
                                      onPressed: () {
                                        context
                                            .read<IsGuideBloc>()
                                            .add(IsGuide());
                                      },
                                      child: Text(
                                        'تحديث',
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontWeight:
                                            FontWeight.bold,
                                            fontSize: 16.sp),
                                      )),
                                )
                                    : (state is IsGuideFailed)
                                    ? Center(
                                  child: Text('${state.message}'),
                                )
                                    : SizedBox.shrink();
                              },
                              listener: (context, state) {}),
                        ),
                      )),
                ],
              )),
        ),
      ],
    );
  }
}
