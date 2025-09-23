import 'package:shared_preferences/shared_preferences.dart';
import 'package:taibah/core/utils/helpers/validator.dart';
import 'package:taibah/main.dart';

class ContactParam extends Validator{
  int?userID;
  String?name;
  String?email;
  String?title;
  String?message;
  String?reason;

  ContactParam({
    this.userID,
    this.name,
    this.email,
    this.title,
    this.message,
    this.reason,
  });

  // Factory constructor with all null values
  factory ContactParam.newParam() {
    return ContactParam(
      userID: null,
      name: null,
      email: null,
      title: null,
      message: null,
      reason: 'حجز موعد مع مكتب',
    );
  }

  // copyWith method
  ContactParam copyWith({
    int? userID,
    String? name,
    String? email,
    String? title,
    String? message,
    String? reason,
  }) {
    return ContactParam(
      userID: userID ?? this.userID,
      name: name ?? this.name,
      email: email ?? this.email,
      title: title ?? this.title,
      message: message ?? this.message,
      reason: reason ?? this.reason,
    );
  }

  // toJson method
 Future< Map<String, dynamic>> toJson() async{
   final sharedPreferences = await SharedPreferences.getInstance();
   final USERID = await  sharedPreferences.getInt('userID');
    return {
      'user_id': USERID,
      'name': name,
      'email': email,
      'title': title,
      'message': message,
      'reason': reason,
    };
  }
}