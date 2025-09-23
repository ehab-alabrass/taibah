import 'package:flutter/material.dart';
import 'package:taibah/core/utils/constanst/app_colors.dart';

class PhoneNumberField extends StatefulWidget{
  final ValueChanged<String> onChanged;
  final FormFieldValidator<String> validator;
  final String? hintText;
  final String? currentValue;

  const PhoneNumberField({super.key, required this.onChanged, required this.validator, this.hintText, this.currentValue});

  @override
  State<StatefulWidget> createState() {
    return _PhoneNumberField();
  }


}

class _PhoneNumberField extends State<PhoneNumberField>{
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: widget.validator,
      onChanged: widget.onChanged,
      initialValue: widget.currentValue,
      keyboardType: TextInputType.number,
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