import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taibah/core/params/campaign_param.dart';
import 'package:taibah/core/utils/shared/fieldes/string_field.dart';

class CampaignRegisterForm extends StatefulWidget{
  final GlobalKey<FormState> formKey;
  final ValueChanged<CampaignParam> onChanged;
  final CampaignParam param;

  const CampaignRegisterForm({super.key, required this.formKey, required this.onChanged, required this.param});

  @override
  State<StatefulWidget> createState() {
   return _CampaignRegisterForm();
  }

}
class _CampaignRegisterForm extends State<CampaignRegisterForm>{
  @override
  Widget build(BuildContext context) {
   return SingleChildScrollView(
     child: Form(
       key: widget.formKey,
       child: Column(children: [
         Container(
           padding: EdgeInsets.symmetric(horizontal: 20.w,vertical: 10.h),
           alignment: Alignment.center,
           child: StringField(onChanged: (value)=>widget.onChanged(widget.param.copyWith(code: value
           )),
               validator: widget.param.emptyValidate,
           currentValue: widget.param.code,
           hintText: 'Enter the Code',
           ),
         )
       ],),
     ),
   );
  }
  
}