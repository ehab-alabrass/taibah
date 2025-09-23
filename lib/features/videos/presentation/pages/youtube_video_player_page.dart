import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taibah/core/utils/constanst/app_colors.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class YoutubeVideoPlayerPage extends StatefulWidget{
  final String url;
  final String title;

  const YoutubeVideoPlayerPage({super.key, required this.url, required this.title});
  @override
  State<StatefulWidget> createState() {
return _YoutubeVideoPlayerPage();
  }

}

class _YoutubeVideoPlayerPage extends State<YoutubeVideoPlayerPage>{
  late YoutubePlayerController controller;

  @override
  void initState() {
    super.initState();
    controller = YoutubePlayerController(initialVideoId:
    YoutubePlayer.convertUrlToId(widget.url)!,
    );
  }
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
       
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 375.w,
            height: 400.h,
            alignment: Alignment.center,
            child:  YoutubePlayerBuilder(
                player: YoutubePlayer(controller: controller),
                builder: (context,player){
                  return  ListView(
                    children: [
                      player,

                    ],
                  );
                }),
          ),

      ],),
    );
  }

}