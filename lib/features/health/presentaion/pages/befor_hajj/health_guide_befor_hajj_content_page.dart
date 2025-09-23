import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:taibah/core/utils/constanst/text_constant.dart';
import 'package:taibah/features/health/presentaion/widgets/health_content.dart';

import '../../../../../core/utils/constanst/app_colors.dart';

class HealthGuideBeforHajjContentPage extends StatefulWidget{
  final int selectedID;

  const HealthGuideBeforHajjContentPage({super.key, required this.selectedID});
  @override
  State<StatefulWidget> createState() {
    return _HealthGuideBeforHajjContentPage();
  }




}

class _HealthGuideBeforHajjContentPage extends State<HealthGuideBeforHajjContentPage>{
  late  PageController _pageController ;
  int selectedItem=0;
  final List<Widget> _pages = const[
    HealthContent(mainText: 'الدليل الصحي-قبل الحج-الحقيبة الطبية',
        text: TextConstant.medicalKit),
    HealthContent(mainText: 'الدليل الصحي-قبل الحج-البطاقة الطبية',
        text: TextConstant.medicalCard),
    HealthContent(mainText: 'الدليل الصحي-قبل الحج-مواد النظافة',
        text: TextConstant.hygieneMaterials),
    HealthContent(mainText: 'الدليل الصحي-قبل الحج-التطعيمات-المظلة الشمسية',
        text: TextConstant.sunShade),
    HealthContent(mainText: 'الدليل الصحي-قبل الحج-التطعيمات-ملابس مناسبة',
        text: TextConstant.appropriateClothing),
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