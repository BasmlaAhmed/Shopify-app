import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store_app_cubit_api/data/services/store_service.dart';
import 'package:store_app_cubit_api/viewmodel/cubit/store_state.dart';

class StoreCubit extends Cubit<StoreState> {
  final StoreService storeService;
  StoreCubit(this.storeService) : super(StoreInitial());

  Future<void> getData() async {
    try {
      emit(StoreLoading());
      final storeData = await storeService.fetchData();
      emit(StoreSuccess(storeData));
    } catch (e) {
      emit(StoreFailure(e.toString()));
    }
  }
}
