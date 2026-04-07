import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../../../../../core/utils/functions/setup_service_locator.dart';
import '../../../../../../core/utils/network/api/network_api.dart';
import '../../../../../../core/utils/network/network_request.dart';
import '../../../../../../core/utils/network/network_utils.dart';
import 'package:gyms/features/auth/login/data/models/login_model/login_model/employee_model.dart';

typedef LoginResponse = Either<String, EmployeeModel>;

abstract class LoginRemoteDataSource {
  Future<LoginResponse> login(String phone, String password);
}

class LoginRemoteDataSourceImpl extends LoginRemoteDataSource {
  @override
  Future<LoginResponse> login(String phone, String password) async {
    LoginResponse loginResponse = left("");

    var formData = FormData.fromMap({
      "phone": phone.trim(),
      "user_pass": password,
    });
    await getIt<NetworkRequest>().requestFutureData<EmployeeModel>(
      Method.post,
      isFormData: true,
      formData: formData,
      url: NewApi.doServerLoginApiCall,
      newBaseUrl: NewApi.baseUrl,
      onSuccess: (data) {
        if (data.status == 200) {
          loginResponse = right(data);
        } else {
          String errorMessage = data.message?.toString() ?? "";
          if (errorMessage.trim().isEmpty) {
            errorMessage = "بيانات الدخول غير صحيحة";
          }
          loginResponse = left(errorMessage);
        }
      },
      onError: (code, msg) {
        loginResponse = left(msg.toString());
      },
    );
    return loginResponse;
  }
}
