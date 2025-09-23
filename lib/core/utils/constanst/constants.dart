import 'package:flutter/material.dart';

class Sizes {
  static double getHeight(context) =>
      MediaQuery
          .of(context)
          .size
          .height;

  static double getWidth(context) =>
      MediaQuery
          .of(context)
          .size
          .width;
}
const String stripePublishKey = 'YOUR_PUBLISH_KEY';

const String stripeSecretKey = 'YOUR_SECRETE_KEY';