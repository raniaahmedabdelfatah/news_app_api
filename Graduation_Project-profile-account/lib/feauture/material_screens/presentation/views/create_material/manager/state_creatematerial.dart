import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../data/model/create_materialmodel.dart';



sealed class materialState {}
final class ProductInitial extends materialState {}
final class ProductLoading extends materialState {}
final class ProductSuccess extends materialState {
  final List<creatmaterialModel> products;
  ProductSuccess(this.products);
}
final class ProductFailure extends materialState {
  final String errorMessage;
  ProductFailure(this.errorMessage);

}