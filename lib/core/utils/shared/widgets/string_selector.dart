import 'dart:developer';

import 'package:flutter/material.dart';


class StringSelector extends StatefulWidget {

  final List<String> options;
  final String initialValue;
  final ValueChanged<String?> onChanged;

  StringSelector({super.key, required this.options, required this.initialValue, required this.onChanged});

  @override
  State<StatefulWidget> createState() {
   return _StringSelector();
  }



}

class _StringSelector extends State<StringSelector>{
  String ? selectedValue;
  @override
  Widget build(BuildContext context) {

    return
        DropdownButton<String>(
          underline: const SizedBox(),
          value:selectedValue?? widget.initialValue,
          items: widget.options.map((String option) {
            return DropdownMenuItem<String>(
              value: option,
              child: Text(option),
            );
          }).toList(),
          onChanged: (String? newValue) {
            if (newValue != null) {
              log('new value : $newValue');
              setState(() {
                selectedValue = newValue;
               widget.onChanged(newValue);
              });

            }
          },
        );




  }

}
