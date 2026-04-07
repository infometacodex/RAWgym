import 'package:gyms/core/utils/functions/base_one_response.dart';

class DeleteAndAddModel extends BaseOneResponse {
  const DeleteAndAddModel({
    super.status,
    super.message,
  });

  factory DeleteAndAddModel.fromJson(Map<String, dynamic> json) {
    return DeleteAndAddModel(
      status: json['status'] as int? ?? (json['success'] == 1 ? 200 : json['success'] == 0 ? 400 : null),
      message: json['message'] as String? ?? (json['success'] == 1 ? "تمت العملية بنجاح" : "تأكد من البيانات واعد المحاولة"),
    );
  }

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
      };
}
