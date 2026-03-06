import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:graduation2/feauture/dashboard_screen/manager/sellerdashboard_apiserves.dart';
import 'package:graduation2/feauture/dashboard_screen/manager/sellerdashboard_state.dart';

import '../../../core/services/api_exceptions.dart';
import '../data/model/productsellerdashboardmodel.dart';

class ProductsellerCubit extends Cubit<ProductsellerdashboardState> {

  ProductsellerCubit() : super(ProductsellerdInitial());

  final ProductsellerdashboardApiService api = ProductsellerdashboardApiService();

  List<ProductsellerdashboardModel> products = [];

  Future<void> getProducts() async {
    try {
      emit(ProductsellerdLoading());

      products = await api.getspacificProducts();

      emit(ProductsellerdSuccess(products));

    } on DioException catch (e) {
      final apiError = ApiExceptions.handleError(e);
      emit(ProductsellerdError(apiError.message));
    } catch (e) {
      emit(ProductsellerdError(e.toString()));
    }
  }
}