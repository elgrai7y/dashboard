import 'package:dio/dio.dart';
class ApiService {
  final String _baseUrl =
      'https://homemadefood-prod-b8dqgrdhazfugxdt.italynorth-01.azurewebsites.net/api/v1/';
  final Dio _dio;

  ApiService(this._dio) {
    _dio.options.baseUrl = _baseUrl;
    BaseOptions(
      connectTimeout: const Duration(seconds: 10), // مهلة الاتصال
      receiveTimeout: const Duration(seconds: 15), // مهلة الاستلام
      sendTimeout: const Duration(seconds: 10), // مهلة الإرسال
    );
   // _dio.interceptors.add(ApiInterceptor(_dio));
  }

  Future<Map<String, dynamic>> get({required String endPoint}) async {
    var response = await _dio.get('$_baseUrl$endPoint');
    return response.data;
  }

  Future<Map<String, dynamic>> post({
    required String endPoint,
    bool isFromData = false,
    required dynamic data, // FormData or Map
  }) async {
    final response = await _dio.post(
      '$_baseUrl$endPoint',
      data: data,
      options: Options(
        contentType: isFromData ? 'multipart/form-data' : 'application/json',
      ),
    );
    return response.data;
  }

  Future<Map<String, dynamic>> put({
    required String endPoint,
    bool isFromData = false,
    required dynamic data, // FormData or Map
  }) async {
    final response = await _dio.put(
      '$_baseUrl$endPoint',
      data: data,
      options: Options(
        contentType: isFromData ? 'multipart/form-data' : 'application/json',
      ),
    );
    return response.data;
  }

  Future<Map<String, dynamic>> patch({
    required String endPoint,
    required dynamic data, // FormData or Map
    bool isFromData = false,
    String id = "",
  }) async {
    var response = await _dio.patch(
      '$_baseUrl$endPoint/$id',
      data: data,
      options: Options(
        contentType: isFromData ? 'multipart/form-data' : 'application/json',
      ),
    );
    return response.data;
  }

  Future<Map<String, dynamic>> delete({
    required String endPoint,
    String id = "",
  }) async {
    final url = '$_baseUrl$endPoint/$id';
    final response = await _dio.delete(url);
    return response.data;
  }
}
