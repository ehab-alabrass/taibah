
import 'package:flutter/material.dart';
import 'package:taibah/features/Hajj%20rituals/presentation/widgets/hajj_alifrad/fifth_ifrad_widget.dart';
import 'package:taibah/features/Hajj%20rituals/presentation/widgets/hajj_alifrad/first_ifrad_widget.dart';
import 'package:taibah/features/Hajj%20rituals/presentation/widgets/hajj_alifrad/fourth_ifrad_widget.dart';
import 'package:taibah/features/Hajj%20rituals/presentation/widgets/hajj_alifrad/second_ifrad_widget.dart';
import 'package:taibah/features/Hajj%20rituals/presentation/widgets/hajj_alifrad/sixth_ifrad_widget.dart';
import 'package:taibah/features/Hajj%20rituals/presentation/widgets/hajj_alifrad/third_ifrad_widget.dart';

import '../../../../core/navigator_utils.dart';
import '../../../../core/utils/constanst/app_colors.dart';
import '../widgets/quran_hajj/fifth_quran_widget.dart';
import '../widgets/quran_hajj/first_quran_widget.dart';
import '../widgets/quran_hajj/fourth_quran_widget.dart';
import '../widgets/quran_hajj/second_quran_widget.dart';
import '../widgets/quran_hajj/sixth_quran_widget.dart';
import '../widgets/quran_hajj/third_quran_widget.dart';


class HajjQuranPage extends StatefulWidget {
  @override
  _HajjQuranPageState createState() => _HajjQuranPageState();
}

class _HajjQuranPageState extends State<HajjQuranPage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Widget> _pages = [
    FirstQuranWidget(),
    SecondQuranWidget(),
    ThirdQuranWidget(),
    FourthQuranWidget(),
    FifthQuranWidget(),
    SixthQuranWidget(),
  ];

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _pageController.animateToPage(
        _currentPage + 1,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.animateToPage(
        _currentPage - 1,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('حج القرآن'),
        centerTitle: true,
        leading: IconButton(onPressed: (){
          pop(context);
        },icon:Icon(Icons.arrow_back,color: AppColors.primary,) ,),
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
                    _currentPage = index;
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
                  onPressed: _currentPage > 0 ? _previousPage : null,
                ),
                // Dots indicator
                Row(
                  children: List.generate(
                    _pages.length,
                        (index) => Container(
                      margin: EdgeInsets.symmetric(horizontal: 4),
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _currentPage == index
                            ? Colors.white
                            : Colors.grey,
                      ),
                    ),
                  ),
                ),
                // Right arrow
                IconButton(
                  icon: Icon(Icons.arrow_forward, color: Colors.white),
                  onPressed: _currentPage < _pages.length - 1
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