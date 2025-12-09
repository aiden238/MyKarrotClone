import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/repositories/product_repository.dart';
import '../../data/models/product_model.dart';

part 'product_provider.g.dart';

/// Product Repository Provider
@riverpod
ProductRepository productRepository(ProductRepositoryRef ref) {
  return ProductRepository();
}

/// Product List Provider (위치별)
@riverpod
class ProductList extends _$ProductList {
  @override
  Future<List<ProductModel>> build(String location) async {
    final repository = ref.watch(productRepositoryProvider);
    return await repository.getProducts(location: location);
  }

  // 새로고침
  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repository = ref.read(productRepositoryProvider);
      return await repository.getProducts(location: location);
    });
  }

  // 상품 추가
  Future<void> addProduct(ProductModel product) async {
    final repository = ref.read(productRepositoryProvider);
    await repository.createProduct(product);
    await refresh();
  }
}

/// Product Detail Provider
@riverpod
Future<ProductModel> productDetail(
  ProductDetailRef ref,
  String productId,
) async {
  final repository = ref.watch(productRepositoryProvider);
  return await repository.getProductById(productId);
}

/// Like Toggle Action
@riverpod
class LikeAction extends _$LikeAction {
  @override
  FutureOr<void> build() {}

  Future<void> toggle(String productId, String userId) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repository = ref.read(productRepositoryProvider);
      await repository.toggleLike(productId, userId);
    });
  }
}
