import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gyms/core/utils/constants.dart';
import 'package:gyms/core/utils/functions/setup_service_locator.dart';
import 'package:gyms/features/auth/login/domain/entities/employee_entity.dart';
import 'package:gyms/features/subscribtions/data/models/delete_and_add_model.dart';
import 'package:hive/hive.dart';

import '../../../../../core/utils/network/api/network_api.dart';
import '../../../../../core/utils/network/network_request.dart';
import '../../../../../core/utils/network/network_utils.dart';

typedef SendInvitationResponse = Either<String, String>;

abstract class SendInvitationRemoteDataSource {
  Future<SendInvitationResponse> sendInvitation(phone, name, nationalId);
}

class SendInvitationRemoteDataSourceImpl
    extends SendInvitationRemoteDataSource {
  @override
  Future<SendInvitationResponse> sendInvitation(phone, name, nationalId) async {
    SendInvitationResponse sendInvitationResponse = left("");
    var box = Hive.box<EmployeeEntity>(kEmployeeDataBox);

    var body = {
      "person_tel": phone,
      "person_name": name,
      "person_card": nationalId,
      "mem_id": box.get(kEmployeeDataBox)!.memId
    };


    
    try {
      var response = await DioUtils.instance.getDio().post(
        "${NewApi.baseUrl}${NewApi.doServerSendInvitation}",
        data: body,
        options: Options(contentType: Headers.formUrlEncodedContentType),
      );

      Map<String, dynamic> responseData;
      if (response.data is String) {
        responseData = json.decode(response.data);
      } else {
        responseData = response.data;
      }

      if (responseData.containsKey('data') && responseData['data'] is Map) {
        responseData = responseData['data'];
      }

      var data = DeleteAndAddModel.fromJson(responseData);

      if (data.status == 200) {
        sendInvitationResponse = right(data.message ?? "تم الارسال بنجاح");
      } else {
        String errMsg = data.message ?? "";
        if (errMsg.isEmpty) {
          errMsg = "حدث خطأ من الخادم (البيانات غير صحيحة)";
        }
        sendInvitationResponse = left(errMsg);
      }
    } catch (e) {
      sendInvitationResponse = left("حدث خطأ في الاتصال أو الإرسال");
    }

    return sendInvitationResponse;
  }
}
