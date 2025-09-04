import 'package:get/get.dart';

class Crud {
  final String baseUrl;

  Crud({required this.baseUrl});

  Future<Response> getData(String endpoint) async {
    try {
      return await GetConnect().get(baseUrl + endpoint);
    } catch (e) {
      return Response(statusCode: 500, statusText: e.toString());
    }
  }

  Future<Response> postData(String endpoint, Map<String, dynamic> data) async {
    try {
      return await GetConnect().post(baseUrl + endpoint, data);
    } catch (e) {
      return Response(statusCode: 500, statusText: e.toString());
    }
  }
}
