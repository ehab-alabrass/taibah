import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:taibah/core/utils/helpers/validator.dart';

class AuthParam extends Validator {
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? password;
  final String? cPassword;
  final String? phone;

  AuthParam(this.firstName, this.lastName, this.email, this.password,
      this.cPassword, this.phone);

  factory AuthParam.newParam() {
    return AuthParam(null, null, null, null, null, null);
  }

Future<Map<String,dynamic>> toJsonRegister()async{
final  fcMToken = await FirebaseMessaging.instance.getToken();
    return {
      'first_name': firstName,
      'last_name': lastName,
      'email': email,
      'password': password,
      'c_password': cPassword,
      'phone_number': phone,
      'device_token':fcMToken,

    };
}

  Map<String,dynamic> toJsonLogin(){
    return {

      'email': email,
      'password': password,

    };
  }
  AuthParam copyWith({
    String? firstName,
    String? lastName,
    String? email,
    String? password,
    String? cPassword,
    String? phone,
  }) {
    return AuthParam(
        firstName ?? this.firstName,
        lastName ?? this.lastName,
        email ?? this.email,
        password ?? this.password,
        cPassword ?? this.cPassword,
        phone ?? this.phone);
  }
}
