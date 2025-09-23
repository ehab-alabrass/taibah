import 'package:taibah/core/utils/helpers/validator.dart';

class CampaignParam extends Validator{
  final String ?code;

  CampaignParam(this.code);

  factory CampaignParam.newParam(){
    return CampaignParam(null);
  }

  Map<String,dynamic> toJSon(){
    return {
      'code':code,
    };
  }
  CampaignParam copyWith({
    String?code,
}){
    return CampaignParam(code??this.code);
  }

}