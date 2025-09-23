import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taibah/features/Circumambulation%20system/presentation/pages/circumambulation_home_page.dart';
import 'package:taibah/features/Frequently%20Asked%20Questions/presentation/pages/questions_home_page.dart';
import 'package:taibah/features/Hajj%20rituals/presentation/pages/hajj_types_page.dart';
import 'package:taibah/features/Hajj%20rituals/presentation/pages/omra_page.dart';
import 'package:taibah/features/auth/data/data_sources/local/auth_local_data_source.dart';
import 'package:taibah/features/auth/data/data_sources/remote/auth_remote_data_source.dart';
import 'package:taibah/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:taibah/features/auth/domain/use_cases/logout_use_case.dart';
import 'package:taibah/features/auth/presentation/manager/blocs/logout/logout_bloc.dart';
import 'package:taibah/features/auth/presentation/pages/login_screen.dart';
import 'package:taibah/features/contact/presentation/pages/contact_us_home_page.dart';
import 'package:taibah/features/contact/presentation/pages/follow_us_home_page.dart';
import 'package:taibah/features/health/presentaion/pages/health_type_page.dart';
import 'package:taibah/features/prayers/presentation/pages/prayers_home_page.dart';
import 'package:taibah/features/tasks/presentation/pages/user_tasks_page.dart';
import 'package:taibah/features/track/presentation/pages/haram_guide_home_page.dart';

import 'package:taibah/features/trips/presentation/pages/hotels.dart';
import 'package:taibah/features/trips/presentation/pages/trip_details.dart';
import 'package:taibah/features/videos/presentation/pages/videos_home_page.dart';

import '../../../../features/trips/data/data_sources/remote/trips_remote_data_source.dart';
import '../../../../features/trips/data/repositories/trips_repository_impl.dart';
import '../../../../features/trips/domain/use_cases/get_trips_use_case.dart';
import '../../../../features/trips/presentation/manager/blocs/get-trips/get_trips_bloc.dart';
import '../../constanst/app_colors.dart';

class MainPage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _MainPage();
  }
}

class _MainPage extends State<MainPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Stack(children: [
    Positioned.fill(
    child: Image.asset(
      'assets/images/background.jpg',
      fit: BoxFit.fill,
    ),
    ),Scaffold(
      backgroundColor: Colors.transparent,
      key: _scaffoldKey,
      appBar: AppBar(
        leading:IconButton(
            onPressed: () {
              _scaffoldKey.currentState?.openDrawer();
            },
            icon: Icon(Icons.menu,color: AppColors.primary,)),

      ),
      drawer: Drawer(
          child: Container(
              padding: EdgeInsets.all(15),
              child: ListView(
                padding: EdgeInsets.all(10.dm),
                children: [
                  const DrawerHeader(child: CircleAvatar(
                    backgroundImage: AssetImage('assets/images/photo.jpg'),
                  )),
                  ListTile(
                    leading: Icon(Icons.home,color: AppColors.primary,),

                    contentPadding: EdgeInsets.only(left: 100.w),
                    title: Text('الرئيسية',style: TextStyle(fontSize: 20.sp,color: Colors.white)),
                    onTap: () {
                      Navigator.pop(context);
                    },
                  ),
                  ListTile(
                    leading: Icon(Icons.hotel,color: AppColors.primary,),

                    contentPadding: EdgeInsets.only(left: 100.w),
                    title: Text('الفنادق',style: TextStyle(fontSize: 20.sp,color: Colors.white)),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>const HotelsContentPage()));
                    },
                  ),
                  ListTile(
                    leading: Icon(Icons.task_sharp,color: AppColors.primary,),

                    contentPadding: EdgeInsets.only(left: 60.w),
                    title: Text('المهام اليومية',style: TextStyle(fontSize: 20.sp,color: Colors.white)),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>UserTasksPage()));
                    },
                  ),
                  ListTile(
                    leading: Icon(Icons.mosque_outlined,color: AppColors.primary),

                    contentPadding: EdgeInsets.only(left: 60.w),
                    title: Text('مناسك الحج',style: TextStyle(fontSize: 20.sp,color: Colors.white)),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>HajjTypesPage()));
                    },
                  ),
                  ListTile(
                    leading: Icon(Icons.person,color: AppColors.primary),

                    contentPadding: EdgeInsets.only(left: 60.w),
                    title: Text('مناسك العمرة',style: TextStyle(fontSize: 20.sp,color: Colors.white)),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>OmraPage()));

                    },
                  ),
                  ListTile(
                    leading: Icon(Icons.menu_book,color: AppColors.primary),

                    contentPadding: EdgeInsets.only(left: 100.w),
                    title: Text('الأدعية',style: TextStyle(fontSize: 20.sp,color: Colors.white)),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>PrayersHomePage()));

                    },
                  ),
                  ListTile(
                    leading: Icon(Icons.rotate_90_degrees_ccw,color: AppColors.primary),

                    contentPadding: EdgeInsets.only(left: 100.w),
                    title: Text('التطويف',style: TextStyle(fontSize: 20.sp,color: Colors.white),),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>CircumambulationHomePage()));

                    },
                  ),
                  ListTile(
                    leading: Icon(Icons.video_collection,color: AppColors.primary),

                    contentPadding: EdgeInsets.only(left: 100.w),
                    title: Text('المرئيات',style: TextStyle(fontSize: 20.sp,color: Colors.white)),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>VideosHomePage()));
                    },
                  ),
                  ListTile(
                    leading: Icon(Icons.directions_run,color: AppColors.primary),

                    contentPadding: EdgeInsets.only(left: 80.w),
                    title: Text('دليل الحرم',style: TextStyle(fontSize: 20.sp,color: Colors.white)),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>HaramGuideHomePage()));
                    },
                  ),

                  ListTile(
                    leading: Icon(Icons.local_hospital,color: AppColors.primary),

                    contentPadding: EdgeInsets.only(left: 100.w),
                    title: Text('الصحة',style: TextStyle(fontSize: 20.sp,color: Colors.white)),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>HealthTypePage()));
                    },
                  ),
                  ListTile(
                    leading: Icon(Icons.question_mark,color: AppColors.primary),

                    contentPadding: EdgeInsets.only(left: 60.w),
                    title: Text('الأسئلة الشائعة',style: TextStyle(fontSize: 20.sp,color: Colors.white)),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>QuestionsHomePage()));

                    },
                  ),
                  ListTile(
                    leading: Icon(Icons.wifi,color: AppColors.primary),

                    contentPadding: EdgeInsets.only(left: 100.w),
                    title: Text('تتابعنا',style: TextStyle(fontSize: 20.sp,color: Colors.white)),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>
                          FollowUsHomePage()
                      ));
                    },
                  ),

                  ListTile(
                    leading: Icon(Icons.contact_mail_rounded,color: AppColors.primary),

                    contentPadding: EdgeInsets.only(left: 80.w),
                    title: Text('تواصل معنا',style: TextStyle(fontSize: 20.sp,color: Colors.white)),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>
                          ContactUsHomePage()
                      ));
                    },
                  ),

                  BlocProvider(create: (_){
                    return LogoutBloc(useCase: LogoutUseCase(repository: AuthRepositoryImpl(remoteDataSource:
                    AuthRemoteDataSourceWithDio(dio: Dio()), localDataSource: AuthLocalDataSourceUsingSharedPreferences())));
                  },child: BlocConsumer<LogoutBloc,LogoutState>(
                    listener: (context,logoutState){
                      if(logoutState is LogoutSuccess){
                        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)=>LoginScreen()),
                              (Route<dynamic> route) => false,);
                      }

                    },
                    builder: (context,logoutState){
                      return    ListTile(

                        leading: Icon(Icons.logout,color: AppColors.primary,),

                        contentPadding: EdgeInsets.only(left: 60.w),
                        title: (logoutState is LogoutLoading)?const CircularProgressIndicator(): Text('تسجيل الخروج',style: TextStyle(fontSize: 20.sp,color: Colors.white)),
                        onTap: () {
                          context.read<LogoutBloc>().add(DoLogout());
                        },
                      );
                    },
                  ),),

                ],
              ))),

      drawerDragStartBehavior: DragStartBehavior.down,
      drawerEnableOpenDragGesture: true,
      body:SingleChildScrollView(child:
      Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            width: 350.w,
            height: 50.h,
            alignment: Alignment.center,
            child: Text('الرحلات',style: TextStyle(fontWeight: FontWeight.bold,color: AppColors.primary,
                fontSize: 26.sp),),
          ),
          BlocProvider(
            create: (_) {
              return GetTripsBloc(
                  useCase: GetTripsUseCase(
                      repository:TripsRepositoryImpl(
                          remoteDataSource:
                          TripsRemoteDataSourceWithDio(dio: Dio()))))
                ..add(GetTrips());
            },
            child: BlocBuilder<GetTripsBloc, GetTripsState>(
                builder: (context, state) {
                  return (state is GetTripsLoading)
                      ? CircularProgressIndicator()
                      :(state is GetTripsSuccess)?
                  SingleChildScrollView(
                    scrollDirection: Axis.vertical,
                    child: Container(
                      width: 375.w,
                      height: 700.h,
                      decoration: BoxDecoration(),
                      child: RefreshIndicator(child: ListView.builder(
                          itemCount: state.entity.data!.length,
                          // gridDelegate:
                          // const SliverGridDelegateWithFixedCrossAxisCount(
                          //   crossAxisCount: 2, // Number of columns
                          //   crossAxisSpacing: 10.0, // Horizontal spacing
                          //   mainAxisSpacing: 10.0, // Vertical spacing
                          //   childAspectRatio: 1.0, // Width / height ratio
                          // ),
                          itemBuilder: (context, index) {
                            return Column(

                              children: [
                                GestureDetector(
                                  onTap: (){
                                    Navigator.push(context, MaterialPageRoute(builder: (context){
                                      return TripDetails(tripID: state.entity.data![index].id!);
                                    }));
                                  },
                                  child: Padding(padding: EdgeInsets.symmetric(
                                    vertical: 10.h
                                  ),
                                  child: Container(
                                    width: 360.w,
                                    height: 200.h,
                                    decoration: BoxDecoration(

                                      borderRadius: BorderRadius.circular(15),
                                      boxShadow: [
                                        BoxShadow(

                                          color:AppColors.primary.withOpacity(0.2), // Shadow color
                                          spreadRadius: 1, // How much the shadow spreads
                                          blurRadius: 1, // Blur effect
                                          offset: Offset(1, 1),
                                        )
                                      ],
                                      // color: Colors.grey.withOpacity(0.5)
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Column(
                                          mainAxisAlignment: MainAxisAlignment.spaceAround,

                                          children: [
                                            Text(' مكتب ${state.entity.data![index].office!.name}',style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 20.sp,
                                              color: AppColors.primary
                                            ),),
                                            Text('من ${state.entity.data![index].getStartDateDay()} إلى ${state.entity.data![index].getEndDateDay()}',style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 18.sp
                                            ),),
                                            Text('${state.entity.data![index].typeOfTrip()}',style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 18.sp,

                                            ),),
                                          ],),
                                        Container(
                                          width: 180.w,
                                          height: 200.h,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.only(topLeft: Radius.circular(15),
                                              bottomLeft: Radius.circular(15),),
                                            image:DecorationImage(image: (state.entity.data![index].type=='umrah')?
                                            AssetImage('assets/images/omrah3.jpg'):
                                            AssetImage('assets/images/haj3.jpg'),
                                                fit: BoxFit.fill
                                            ),
                                          ),
                                        ),

                                      ],
                                    ),
                                  ),),


                                ),




                              ],
                            );
                          }),
                          onRefresh: ()async{
                            context.read<GetTripsBloc>().add(GetTrips());}
                      ),
                    ),):(state is GetTripsFailed)?
                  Center(
                    child: Text('${state.message}'),
                  ): Center();
                }),
          ),
        ],
      )),
    )]);
  }
}
