import 'package:dio/dio.dart';
import 'package:store_app_cubit_api/data/model/store_model.dart';

class StoreService {
  Dio dio = Dio();
  Future<List<StoreModel>> fetchData() async {
    final response = await dio.get("https://fakestoreapi.com/products");
    if (response.statusCode == 200) {
      final List data = response.data;
      return data.map((e) => StoreModel.fromJson(e)).toList();
    } else {
      throw Exception("Failed");
    }
  }
}
