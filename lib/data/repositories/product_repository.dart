import '../models/product_model.dart';
import '../../config/supabase_config.dart';

/// Product Repository - 상품 CRUD
class ProductRepository {
  final _supabase = SupabaseConfig.client;

  // 상품 목록 조회 (위치별)
  Future<List<ProductModel>> getProducts({
    required String location,
    int limit = 20,
    int offset = 0,
  }) async {
    final response = await _supabase
        .from('products')
        .select('*')
        .eq('location', location)
        .eq('status', 'available')
        .order('created_at', ascending: false)
        .range(offset, offset + limit - 1);

    return (response as List)
        .map((json) => ProductModel.fromJson(json))
        .toList();
  }

  // 상품 상세 조회
  Future<ProductModel> getProductById(String id) async {
    final response = await _supabase
        .from('products')
        .select('*')
        .eq('id', id)
        .single();

    return ProductModel.fromJson(response);
  }

  // 상품 등록
  Future<ProductModel> createProduct(ProductModel product) async {
    final response = await _supabase
        .from('products')
        .insert(product.toJson())
        .select()
        .single();

    return ProductModel.fromJson(response);
  }

  // 상품 수정
  Future<ProductModel> updateProduct(String id, Map<String, dynamic> data) async {
    final response = await _supabase
        .from('products')
        .update(data)
        .eq('id', id)
        .select()
        .single();

    return ProductModel.fromJson(response);
  }

  // 상품 삭제
  Future<void> deleteProduct(String id) async {
    await _supabase.from('products').delete().eq('id', id);
  }

  // 좋아요 토글
  Future<void> toggleLike(String productId, String userId) async {
    final existing = await _supabase
        .from('likes')
        .select()
        .eq('product_id', productId)
        .eq('user_id', userId)
        .maybeSingle();

    if (existing == null) {
      await _supabase.from('likes').insert({
        'product_id': productId,
        'user_id': userId,
      });
    } else {
      await _supabase
          .from('likes')
          .delete()
          .eq('product_id', productId)
          .eq('user_id', userId);
    }
  }

  // 조회수 증가
  Future<void> incrementViews(String productId) async {
    await _supabase.rpc('increment_product_views', params: {
      'product_id': productId,
    });
  }
}
