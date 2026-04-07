import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gyms/core/utils/constants.dart';
import 'package:gyms/core/utils/functions/setup_service_locator.dart';
import 'package:gyms/features/inbody/data/models/all_inbody.dart';
import 'package:hive/hive.dart';
import '../../../../../../core/utils/network/api/network_api.dart';
import '../../../../../../core/utils/network/network_request.dart';
import '../../../../../../core/utils/network/network_utils.dart';
import '../../../../auth/login/domain/entities/employee_entity.dart';
import '../../models/my_inbody_model.dart';

typedef AllInbodyResponse = Either<String, AllInbodyList>;

abstract class AllInbodyRemoteDataSource {
  Future<AllInbodyResponse> fetchAllInbody(String userId);
}

class AllInbodyRemoteDataSourceImpl extends AllInbodyRemoteDataSource {
  @override
  Future<AllInbodyResponse> fetchAllInbody(String userId) async {
    var box = Hive.box<EmployeeEntity>(kEmployeeDataBox);
    AllInbodyResponse allInbodyResponse = left("");
    var body = {
      "page": "1",
      "per_page": "100",
      "mem_id": box.get(kEmployeeDataBox)!.memId
    };
    
    try {
      var response = await DioUtils.instance.getDio().post(
        "${NewApi.baseUrl}${NewApi.doServerGetInbodyList}",
        data: body,
        options: Options(contentType: Headers.formUrlEncodedContentType),
      );

      Map<String, dynamic> responseData;
      if (response.data is String) {
        responseData = json.decode(response.data);
      } else {
        responseData = response.data;
      }

      // Unwrap if wrapped
      if (responseData.containsKey('data') && responseData['data'] is Map) {
        responseData = responseData['data'];
      }

      var data = MyInbodyModel.fromJson(responseData);

      if (data.status == 200 && data.data != null) {
        allInbodyResponse = right(data.data!);
      } else {
        String errMsg = data.message ?? "";
        if (errMsg.isEmpty || errMsg == "Some Thing Wrong Happened") {
          errMsg = "لا توجد احصائيات للجسم";
        }
        allInbodyResponse = left(errMsg);
      }
    } catch (e) {
      allInbodyResponse = left("حدث خطأ في عرض الإحصائيات");
    }

    return allInbodyResponse;
  }
}
