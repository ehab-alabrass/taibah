import 'package:shared_preferences/shared_preferences.dart';
import 'package:taibah/core/utils/helpers/validator.dart';

class MessageParam extends Validator{
  String ?messageContent;

  MessageParam(this.messageContent);
  factory MessageParam.newParam(){
    return MessageParam(null);
  }

  MessageParam copyWith({
    String?messageContent,
}){
    return MessageParam(messageContent??this.messageContent);
  }
  void clear(){
    messageContent = null;
  }

  Future<Map<String,dynamic>>toJson()async{
    final sharedPreferences = await SharedPreferences.getInstance();
    final USER_ID = await  sharedPreferences.getInt('userID');
    return {
      'message_content':messageContent,
      'id':USER_ID,
    };
  }
}