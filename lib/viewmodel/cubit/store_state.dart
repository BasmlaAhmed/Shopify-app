import 'package:store_app_cubit_api/data/model/store_model.dart';

abstract class StoreState {}

class StoreInitial extends StoreState {}

class StoreLoading extends StoreState {}

class StoreSuccess extends StoreState {
  final List<StoreModel> storeData;
  StoreSuccess(this.storeData);
}

class StoreFailure extends StoreState {
  final String errorMsg;
  StoreFailure(this.errorMsg);
}
