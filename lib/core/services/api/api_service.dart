import 'package:dio/dio.dart';
import 'package:foodplanner/core/network/api_endpoints.dart';


class ApiService {
 
  ApiEndpoints? apiEndpoints;  
  final Dio _dio;
  ApiService(this._dio)  {
    apiEndpoints = ApiEndpoints(); 
  }
  Future<Map<String, dynamic>> get({
    required String endPoint,
    Map<String, dynamic>? queryParameters,
  }) async {
    final Response<Map<String, dynamic>> response = await _dio.get(
      "${apiEndpoints?.baseUrl}/$endPoint",
      queryParameters: queryParameters,
    );
    return response.data as Map<String, dynamic>;
  }
}
