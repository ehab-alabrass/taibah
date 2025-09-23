import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:taibah/core/utils/constanst/text_constant.dart';
import 'package:taibah/features/health/presentaion/widgets/health_content.dart';

import '../../../../core/utils/constanst/app_colors.dart';

class HealthGuideSpecialCasesContentPage extends StatefulWidget{
  final int selectedID;

  const HealthGuideSpecialCasesContentPage({super.key, required this.selectedID});
  @override
  State<StatefulWidget> createState() {
    return _HealthGuideSpecialCasesContentPage();
  }




}

class _HealthGuideSpecialCasesContentPage extends State<HealthGuideSpecialCasesContentPage>{
  late  PageController _pageController ;
  int selectedItem=0;
  final List<Widget> _pages = const[
    HealthContent(mainText: 'الدليل الصحي-حالات خاصة-السكري',
        text: TextConstant.specialCasesDiabetes),
    HealthContent(mainText: 'الدليل الصحي-حالات خاصة-الربو',
        text: TextConstant.specialCasesAsthma),
    HealthContent(mainText: 'الدليل الصحي-حالات خاصة-القلب',
        text: TextConstant.specialCasesHeart),
    HealthContent(mainText: 'الدليل الصحي-حالات خاصة-الحساسية',
        text: TextConstant.specialCasesAllergy),
    HealthContent(mainText: 'الدليل الصحي-حالات خاصة-الكلى',
        text: TextConstant.kidneyCases),
    HealthContent(mainText: 'الدليل الصحي-حالات خاصة-الصرع',
        text: TextConstant.epilepsyCases),

  ];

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
    selectedItem = widget.selectedID;
    log('content number : $selectedItem');
    _pageController = PageController(initialPage: selectedItem);
    log( '${_pageController.initialPage}');

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('حج الافراد'),
        centerTitle: true,
        backgroundColor: AppColors.fourthColor,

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
    );
  }

}