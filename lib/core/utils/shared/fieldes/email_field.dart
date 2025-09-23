import 'package:flutter/material.dart';

import '../../constanst/app_colors.dart';

class EmailField extends StatefulWidget{
  final ValueChanged<String> onChanged;
  final FormFieldValidator<String> validator;
  final String? hintText;
  final String? currentValue;

  const EmailField({super.key, required this.onChanged, required this.validator, this.hintText, this.currentValue});

  @override
  State<StatefulWidget> createState() {
   return _EmailField();
  }


}

class _EmailField extends State<EmailField>{
  @override
  Widget build(BuildContext context) {
   return TextFormField(
     validator: widget.validator,
     onChanged: widget.onChanged,
     initialValue: widget.currentValue,
     keyboardType: TextInputType.text,
     decoration: InputDecoration(
         filled: true,
         fillColor: AppColors.fillColor,
         hintText: widget.hintText,
         hintStyle: TextStyle(fontWeight: FontWeight.bold),
         border: OutlineInputBorder(
           borderRadius: BorderRadius.all(Radius.circular(50)),
         )
     ),


   );
  }

}