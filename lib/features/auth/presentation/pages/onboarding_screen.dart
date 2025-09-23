import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taibah/core/utils/constanst/app_colors.dart';
import 'package:taibah/features/auth/presentation/pages/register_screen.dart';

import '../widgets/onboarding_content.dart';

class OnboardingScreen extends StatefulWidget{


  @override
  State<StatefulWidget> createState() {
   return _OnboardingScreen();
  }

}

class _OnboardingScreen extends State<OnboardingScreen>{
  final PageController _controller = PageController();
  int _currentPage = 0;

  // List of onboarding pages
  final List<Widget> _pages = [
    OnboardingContent(
      title: "أهلا بكم في تطبيق طيبة",
      description: "مساعدك الشخصي في مراحل رحلتك إلى بيت الله الحرام",
      description2: '',
    ),
    OnboardingContent(
      title: "مميزات شاملة",
      description: "معلومات شاملة عن المناسك, خرائط تفاعلية , نصائح وإرشادات , خدمات حجز مريحة",
      description2: 'كل ما تحتاجونه في تطبيق واحد',
    ),
    OnboardingContent(
      title: "أنضموا إلينا في رحلة الإيمان",
      description: '',
      description2: 'دعونا نساعدكم في تحقيق أهدافكم الروحية',
    ),
  ];

  void _skipOrDone() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('seen', true);

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => RegisterScreen()),
    );
  }
  @override
  Widget build(BuildContext context) {
    return
      Container(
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
        child:  Scaffold(
          backgroundColor: Colors.transparent,
          body: Stack(
            children: [
              PageView(
                controller: _controller,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                children: _pages,
              ),
              Positioned(
                bottom: 300.h,
                left: 20,
                right: 20,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    Row(
                      children: List.generate(_pages.length, (index) {
                        return Container(
                          margin: EdgeInsets.symmetric(horizontal: 10),
                          width: 50.w,
                          height: 15.h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(10.dm)),
                            color: _currentPage == index
                                ? AppColors.fourthColor
                                : Colors.white,
                          ),
                        );
                      }),
                    ),

                  ],
                ),
              ),
              Positioned(
                  bottom: 10.h,
                  right: 20.h,
                  left: 20.h,
                  child:
              _currentPage == _pages.length - 1
                  ? TextButton(
                style: TextButton.styleFrom(backgroundColor: AppColors.fourthColor),
                onPressed: _skipOrDone,
                child: Text("تم",style: TextStyle(fontSize: 27.sp,color: Colors.white),),
              )
                  : TextButton(
                style: TextButton.styleFrom(backgroundColor: AppColors.fourthColor),
                onPressed: () {
                  _controller.nextPage(
                      duration: Duration(milliseconds: 300),
                      curve: Curves.ease);
                },
                child: Text("التالي",style: TextStyle(fontSize: 27.sp,color: Colors.white),),
              )
              ),
            ],
          ),
        ),
      );


  }
}