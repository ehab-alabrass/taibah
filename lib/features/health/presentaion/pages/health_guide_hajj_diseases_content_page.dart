import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:taibah/core/utils/constanst/text_constant.dart';
import 'package:taibah/features/health/presentaion/widgets/health_content.dart';

import '../../../../core/utils/constanst/app_colors.dart';

class HealthGuideDiseasesHajjContentPage extends StatefulWidget{
  final int selectedID;

  const HealthGuideDiseasesHajjContentPage({super.key, required this.selectedID});
  @override
  State<StatefulWidget> createState() {
    return _HealthGuideDiseasesHajjContentPage();
  }




}

class _HealthGuideDiseasesHajjContentPage extends State<HealthGuideDiseasesHajjContentPage>{
  late  PageController _pageController ;
  int selectedItem=0;
  final List<Widget> _pages = const[
    HealthContent(mainText: 'الدليل الصحي-أمراض الحج-الجهاز التنفسي',
        text: TextConstant.respiratoryDiseases),
    HealthContent(mainText: 'الدليل الصحي-أمراض الحج-النزلات المعوية',
        text: TextConstant.dysentery),
    HealthContent(mainText: 'الدليل الصحي-أمراض الحج-الأمراض الجلدية',
        text: TextConstant.skinDiseases),
    HealthContent(mainText: 'الدليل الصحي-أمراض الحج-الإصابات الحرارية',
        text: TextConstant.heatInjuries),
    HealthContent(mainText: 'الدليل الصحي-أمراض الحج-الحمى الشوكية',
        text: TextConstant.meningitis),
    HealthContent(mainText: 'الدليل الصحي-أمراض الحج-الإجهاد العضلي',
        text: TextConstant.muscularFatigue),
    HealthContent(mainText: 'الدليل الصحي-أمراض الحج-أمراض ما بعد الحج',
        text: TextConstant.postHajjDiseases),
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