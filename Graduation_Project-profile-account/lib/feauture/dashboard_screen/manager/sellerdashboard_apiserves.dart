import 'package:dio/dio.dart';

import '../../../core/services/dio_client.dart';
import '../../../core/utils/pref_helpers.dart';
import '../data/model/productsellerdashboardmodel.dart';

class ProductsellerdashboardApiService {
  final Dio _dio = DioClient().dio; // استخدام الـ DioClient الخاص بك

  Future<List<ProductsellerdashboardModel>> getspacificProducts() async {
    // جلب الـ userId من الكاش
    String? userId = await PrefHelpers.getUserId();

    if (userId == null) {
      throw Exception("User ID not found");
    }

    final response = await _dio.get(
      "/api/Products/GetProductsOfSpecificUser",
      queryParameters: {
        'userId': userId, // إرسال المعرف المطلوب
      },
    );

    // التحقق من أن البيانات قائمة (List) كما في الـ Response
    if (response.data is List) {
      return (response.data as List)
          .map((e) => ProductsellerdashboardModel.fromJson(e))
          .toList();
    } else {
      throw Exception("Invalid data format");
    }
  }
}