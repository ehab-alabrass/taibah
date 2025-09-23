import 'package:taibah/core/utils/extensions/string_extension.dart';

abstract class Validator{
  String?emptyValidate(String?string){
    if(string == null){
      return 'empty field';

    }

    if(string.isWhiteSpace()){
      return 'empty field';
    }
    return null;

  }

  String?emptyValidateDateTime(DateTime?time){
    if(time == null){
      return 'empty field';

    }

    return null;

  }
String?validateEmail(String ?email){
  if(email == null){
    return 'empty field';
  }
  if(email.isWhiteSpace()){
    return 'empty field';
  }
  if(!email.isValidEmail()){
    return 'invalid email';
  }
  return null;
}

String? validatePassword(String?password){
  if(password == null){
    return 'empty field';
  }
  if(password.isWhiteSpace()){
    return 'empty field';
  }
  if(!password.isValidPasswordForm()){
    return 'password must contain small,capital,numbers and symbols ';
  }
  if(!password.isValidPassword()){
    return 'short password';
  }
  return null;
}
String? validateConfirmPassword(String?cPassword,String?password){
  if(cPassword == null){
    return 'empty field';
  }
  if(cPassword.isWhiteSpace()){
    return 'empty field';
  }
  if(cPassword != password){
    return 'not same password';
  }

  return null;
}
}