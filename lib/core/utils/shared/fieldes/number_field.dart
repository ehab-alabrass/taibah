import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../constanst/app_colors.dart';

class NumberField extends StatefulWidget{
  final ValueChanged<String> onChanged;
  final FormFieldValidator<String> validator;
  final String? hintText;
  final String? currentValue;
  final Icon ? prefix;
  final Icon ? suffix;

  const NumberField({super.key, required this.onChanged, required this.validator, this.hintText, this.currentValue, this.prefix, this.suffix});
  @override
  State<StatefulWidget> createState() {
    return _NumberField();
  }

}

class _NumberField extends State<NumberField>{
  @override
  Widget build(BuildContext context) {
    return TextFormField(

      validator: widget.validator,
      onChanged: widget.onChanged,
      initialValue: widget.currentValue,
      keyboardType: TextInputType.text,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
      ],
      decoration: InputDecoration(
          filled: true,
          fillColor: AppColors.fillColor,
          hintText: widget.hintText,
          hintStyle: const TextStyle(fontWeight: FontWeight.bold),
          border: const OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(50)),
          )

      ),


    );

  }

}