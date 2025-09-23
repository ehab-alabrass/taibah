import 'package:taibah/core/utils/helpers/validator.dart';

class TaskParam extends Validator{
  DateTime?endDate;
  String?taskContent;
  TaskParam(this.endDate,this.taskContent);
  factory TaskParam.newParam() {
    return TaskParam( DateTime.now(),null);
  }

  TaskParam copyWith({DateTime? endDate, String? taskContent}) {
    return TaskParam(
      endDate ?? this.endDate,
      taskContent ?? this.taskContent,
    );
  }

  Map<String, dynamic> toJson() {
    DateTime tomorrow = endDate!.add(Duration(days: 1));

    return {
      'endDate': tomorrow.toIso8601String(),
      'taskContent': taskContent,
    };
  }

}