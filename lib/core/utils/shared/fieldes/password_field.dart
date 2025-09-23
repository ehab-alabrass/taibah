import 'package:flutter/material.dart';

import '../../constanst/app_colors.dart';

class PasswordField extends StatefulWidget{
  final ValueChanged<String> onChanged;
  final FormFieldValidator<String> validator;
  final String? hintText;
  final String? currentValue;

  const PasswordField({super.key, required this.onChanged, required this.validator, this.hintText, this.currentValue});

  @override
  State<StatefulWidget> createState() {
    return _PasswordField();
  }


}

class _PasswordField extends State<PasswordField>{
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
          border: const OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(50)),
          )


      ),


    );
  }

}