import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taibah/features/Circumambulation%20system/presentation/widgets/content_widget.dart';

import '../../../../core/utils/constanst/app_colors.dart';
import '../../../../core/utils/constanst/text_constant.dart';

class ContentPage extends StatefulWidget {
  int index;

  ContentPage({super.key, required this.index});
  @override
  State<StatefulWidget> createState() {
    return _ContentPage();
  }
}

class _ContentPage extends State<ContentPage> {
  var secondIndex = 0;
  var counter = 0;
  final List<Widget> _pages = const [
    ContentWidget(title: 'أدعية', content: CircumambulationText.touaffDoaa),
    ContentWidget(title: 'أدعية', content: CircumambulationText.saeeDouaa),
    ContentWidget(title: 'مناسك', content: CircumambulationText.tawafmanask),
    ContentWidget(title: 'مناسك', content: CircumambulationText.safaManasik),
  ];
  @override
  Widget build(BuildContext context) {
    double itemHeight = 50.h;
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
          backgroundColor: AppColors.fourthColor,
          title: Text('التطويف'),
          centerTitle: true,
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 350.w,
              height: 100.h,
              padding: EdgeInsets.symmetric(vertical: 25.dm),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  TextButton(
                      style: TextButton.styleFrom(
                        backgroundColor: AppColors.fourthColor,
                        fixedSize: Size(100, 100),
                      ),
                      onPressed: () {
                        setState(() {
                          widget.index = 0;
                        });
                      },
                      child: Text(
                        'طواف',
                        style: TextStyle(
                            color: (widget.index == 0)
                                ? Colors.white
                                : Colors.grey,
                            fontWeight: FontWeight.bold,
                            fontSize: 16.sp),
                      )),
                  TextButton(
                      style: TextButton.styleFrom(
                        backgroundColor: AppColors.fourthColor,
                        fixedSize: Size(100, 100),
                      ),
                      onPressed: () {
                        setState(() {
                          widget.index = 1;
                        });
                      },
                      child: Text(
                        'سعي',
                        style: TextStyle(
                            color: (widget.index == 1)
                                ? Colors.white
                                : Colors.grey,
                            fontWeight: FontWeight.bold,
                            fontSize: 16.sp),
                      )),
                ],
              ),
            ),
            Expanded(
                child: SingleChildScrollView(
                    child: Container(
              width: 350.w,
              height: 600.h,
              alignment: Alignment.center,
              child: (widget.index == 0 && secondIndex == 0)
                  ? _pages[0]
                  : (widget.index == 0 && secondIndex == 1)
                      ? _pages[2]
                      : (widget.index == 1 && secondIndex == 0)
                          ? _pages[1]
                          : _pages[3],
            ))),
            Container(
              width: 375.w,
              height: 100.h,
              alignment: Alignment.center,
              padding: EdgeInsets.symmetric(vertical: 25.dm, horizontal: 10.dm),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                      style: TextButton.styleFrom(
                        backgroundColor: AppColors.fourthColor,
                        fixedSize: Size(100, 100),
                      ),
                      onPressed: () {
                        setState(() {
                          secondIndex = 0;
                        });
                      },
                      child: Text(
                        'أدعية',
                        style: TextStyle(
                            color:
                                (secondIndex == 0) ? Colors.white : Colors.grey,
                            fontWeight: FontWeight.bold,
                            fontSize: 16.sp),
                      )),
                  // Column(
                  //   mainAxisAlignment: MainAxisAlignment.spaceAround,
                  //   children: [
                  //     Text('عداد الطواف'),
                  //     GestureDetector(
                  //       onTap: (){
                  //         if(counter==7){
                  //           setState(() {
                  //             counter=0;
                  //           });
                  //         }else{
                  //           setState(() {
                  //             counter++;
                  //           });
                  //         }
                  //       },
                  //       child: Container(
                  //         width: 150.w,
                  //         decoration: BoxDecoration(
                  //           color: AppColors.primary,
                  //           border: Border.all(color: AppColors.accent),
                  //           shape: BoxShape.circle,
                  //           boxShadow: [
                  //             BoxShadow(
                  //               color: Colors.black.withOpacity(0.3),
                  //               spreadRadius: 2,
                  //               blurRadius: 8,
                  //               offset: Offset(0, 4),
                  //             ),
                  //           ],
                  //         ),
                  //         alignment: Alignment.center,
                  //         child: Text('${counter}',style: TextStyle(
                  //             color: AppColors.accent,
                  //             fontWeight: FontWeight.bold,
                  //             fontSize: 25.sp
                  //         ),),
                  //       ),
                  //     ),
                  //   ],
                  // ),

                  TextButton(
                      style: TextButton.styleFrom(
                        backgroundColor: AppColors.fourthColor,
                        fixedSize: Size(100, 100),
                      ),
                      onPressed: () {
                        setState(() {
                          secondIndex = 1;
                        });
                      },
                      child: Text(
                        'مناسك',
                        style: TextStyle(
                            color:
                                (secondIndex == 1) ? Colors.white : Colors.grey,
                            fontWeight: FontWeight.bold,
                            fontSize: 16.sp),
                      )),
                ],
              ),
            ),
          ],
        ),
    floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    floatingActionButton: FloatingActionButton(
      backgroundColor: AppColors.fourthColor,
      onPressed: () {
      if(counter==7){
        setState(() {
          counter=0;
        });
      }else{
        setState(() {
          counter++;
        });
      }
    },child: Text('$counter',style: TextStyle(
        color: AppColors.primary,
        fontWeight: FontWeight.bold,
        fontSize: 25.sp
    ),),),
    )]);
  }
}
