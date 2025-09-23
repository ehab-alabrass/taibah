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
const String stripePublishKey = 'pk_test_51Rx0F5CzyWGTUluR4b66HxQeALaxQ8B0TLz0Ejm3UvHYigH3SXFpbMnaVBBNqIS69Day6CIObwDg2cELZHA9VRrd00eKmB5tHq';

const String stripeSecretKey = 'sk_test_51Rx0F5CzyWGTUluRJRp9Y6rHvv7EmNZ9W0dhBLJyRG9az8LOVcJB3LUPHoUorDEAyQWCwJh3bcup7hZPLOL6oJSu00qbPPuF2L';