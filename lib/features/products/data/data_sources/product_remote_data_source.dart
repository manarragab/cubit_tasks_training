import '../../../../core/network/api_client.dart';
import '../../../../core/network/endpoints.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/product_model.dart';

class ProductRemoteDataSource {
  final ApiClient apiClient;

  ProductRemoteDataSource(this.apiClient);

  Future<List<ProductModel>> getProducts() async {
    try {
      final response = await apiClient.get(Endpoints.products);
      final List<dynamic> data = response.data;
      return data.map((json) => ProductModel.fromJson(json)).toList();
    } catch (e) {
      throw ServerException('Failed to get products: ${e.toString()}');
    }
  }

  Future<ProductModel> getProductById(int id) async {
    try {
      final response = await apiClient.get(Endpoints.productById(id));
      return ProductModel.fromJson(response.data);
    } catch (e) {
      throw ServerException('Failed to get product: ${e.toString()}');
    }
  }
}

