import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:taibah/core/utils/constanst/text_constant.dart';
import 'package:taibah/features/health/presentaion/widgets/health_content.dart';

import '../../../../core/utils/constanst/app_colors.dart';

class HealthGuideSwineFluContentPage extends StatefulWidget{
  final int selectedID;

  const HealthGuideSwineFluContentPage({super.key, required this.selectedID});
  @override
  State<StatefulWidget> createState() {
    return _HealthGuideSwineFluContentPage();
  }




}

class _HealthGuideSwineFluContentPage extends State<HealthGuideSwineFluContentPage>{
  late  PageController _pageController ;
  int selectedItem=0;
  final List<Widget> _pages = const[
    HealthContent(mainText: 'الدليل الصحي-إنفلونزا الخنازير',
        text: TextConstant.swineFlu1),
    HealthContent(mainText: 'الدليل الصحي-إنفلونزا الخنازير',
        text: TextConstant.swineFlu2),
    HealthContent(mainText: 'الدليل الصحي-إنفلونزا الخنازير',
        text: TextConstant.swineFlu3),
    HealthContent(mainText: 'الدليل الصحي-إنفلونزا الخنازير',
        text: TextConstant.swineFlu4),
    HealthContent(mainText: 'الدليل الصحي-إنفلونزا الخنازير',
        text: TextConstant.swineFlu5),
    HealthContent(mainText: 'الدليل الصحي-إنفلونزا الخنازير',
        text: TextConstant.swineFlu6),
    HealthContent(mainText: 'الدليل الصحي-إنفلونزا الخنازير',
        text: TextConstant.swineFlu7),
    HealthContent(mainText: 'الدليل الصحي-إنفلونزا الخنازير',
        text: TextConstant.swineFlu8),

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