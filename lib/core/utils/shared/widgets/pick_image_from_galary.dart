import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:taibah/core/utils/constanst/app_colors.dart';
import 'package:taibah/core/utils/helpers/image_picker_helper.dart';
import 'package:taibah/core/utils/shared/manager/blocs/image_picker/image_picker_bloc.dart';

import '../manager/blocs/image_picker/image_picker_state.dart';

class PickImageFromGallary extends StatefulWidget{
  final ValueChanged<XFile?> onChanged;
  final XFile? image;
  final String? path;

  const PickImageFromGallary({super.key, required this.onChanged,required this.image,required this.path});
  @override
  State<StatefulWidget> createState() {
    return _PickImageFromGallary();
  }

  
}

class _PickImageFromGallary extends State<PickImageFromGallary>{
  final ImagePicker _picker = ImagePicker();

  ImageProvider image = const AssetImage("");
  XFile ? imageChoose;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(

        onTap: ()async{



    },
    child: Container(
      width: 350, // or any size you prefer
      height: 300,
      decoration: BoxDecoration(
        color: AppColors.fourthColor,
        image: (imageChoose != null)
            ? DecorationImage(
          image: FileImage(File(imageChoose!.path)),
          fit: BoxFit.cover,
        )
            : (widget.image != null)
            ? DecorationImage(
          image: FileImage(File(widget.image!.path)),
          fit: BoxFit.cover,
        )
            : DecorationImage(image: AssetImage('${widget.path}'),
        fit: BoxFit.cover),
      ),
    ),
    ),

      Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
        IconButton(onPressed: ()async{
          imageChoose = await _picker.pickImage(source: ImageSource.gallery);
          setState(() {

          });
          if(imageChoose!=null){
            setState(() {
              widget.onChanged(imageChoose);
            });
          }
        }, icon: Icon(Icons.add,size: 50,)),
        (imageChoose!=null||widget.image!=null)?
        IconButton(onPressed: (){
          imageChoose =null;
          setState(() {

          });
          widget.onChanged(imageChoose);
          setState(() {

          });

        }, icon: Icon(Icons.delete)):Center(),
      ],),

    ],);
  }

}