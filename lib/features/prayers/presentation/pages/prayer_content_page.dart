import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:taibah/core/utils/constanst/text_constant.dart';
import 'package:taibah/features/health/presentaion/widgets/health_content.dart';
import 'package:taibah/features/prayers/domain/entities/prayers_entity.dart';
import 'package:taibah/features/prayers/presentation/widgets/prayer_content_widget.dart';

import '../../../../core/utils/constanst/app_colors.dart';

class PrayerContentPage extends StatefulWidget{
  final int selectedID;
  final List<OnePrayerEntity> prayers;

  const PrayerContentPage({super.key, required this.selectedID,required this.prayers});
  @override
  State<StatefulWidget> createState() {
    return _PrayerContentPage();
  }




}

class _PrayerContentPage extends State<PrayerContentPage>{
  late  PageController _pageController ;
  int selectedItem=0;
  final List<Widget> _pages = [];

  void _nextPage() {
    if (selectedItem < _pages.length - 1) {
      _pageController.animateToPage(
        selectedItem + 1,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _previousPage() {
    if (selectedItem > 0) {
      _pageController.animateToPage(
        selectedItem - 1,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void initState(){
    super.initState();
    for(int i = 0 ; i<widget.prayers.length;i++){
      _pages.add(PrayerContentWidget(
          mainText: widget.prayers[i].title??'',
          text:  widget.prayers[i].content??''));
    }

    selectedItem = widget.selectedID;
    log('content number : $selectedItem');
    _pageController = PageController(initialPage: selectedItem);
    log( '${_pageController.initialPage}');

  }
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
        title: Text('الأدعية'),
        centerTitle: true,
        backgroundColor: AppColors.fourthColor,
        actions: const [
          // Hamburger menu icon
          Icon(Icons.menu),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.all(20),
              child: PageView(
                controller: _pageController,
                children: _pages,
                onPageChanged: (index) {
                  setState(() {
                    selectedItem = index;
                  });
                },
              ),
            ),
          ),
          Container(
            color: AppColors.fourthColor,
            padding: EdgeInsets.symmetric(vertical: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Left arrow
                IconButton(
                  icon: Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: selectedItem > 0 ? _previousPage : null,
                ),
                Row(
                  children: List.generate(
                    _pages.length,
                        (index) => Container(
                      margin: EdgeInsets.symmetric(horizontal: 4),
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: selectedItem == index
                            ? Colors.white
                            : Colors.grey,
                      ),
                    ),
                  ),
                ),

                // Right arrow
                IconButton(
                  icon: Icon(Icons.arrow_forward, color: Colors.white),
                  onPressed: selectedItem < _pages.length - 1
                      ? _nextPage
                      : null,
                ),
              ],
            ),
          ),
        ],
      ),
    )]);
  }

}