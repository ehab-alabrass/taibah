import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../constanst/app_colors.dart';

class StringField extends StatefulWidget{
  final ValueChanged<String> onChanged;
  final FormFieldValidator<String> validator;
  final String? hintText;
  final String? currentValue;
  final Icon ? prefix;
  final Icon ? suffix;

  const StringField({super.key, required this.onChanged, required this.validator, this.hintText, this.currentValue, this.prefix, this.suffix});
  @override
  State<StatefulWidget> createState() {
    return _StringField();
  }
  
}

class _StringField extends State<StringField>{
  @override
  Widget build(BuildContext context) {
    return TextFormField(

      validator: widget.validator,
      onChanged: widget.onChanged,
      initialValue: widget.currentValue,
      keyboardType: TextInputType.text,
      decoration: InputDecoration(

          filled: true,
          fillColor: AppColors.fourthColor.withOpacity(0.8),
          hintText: widget.hintText,
          hintStyle: const TextStyle(fontWeight: FontWeight.bold),
          border: const OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(50)),
          )

      ),


    );

  }
  
}