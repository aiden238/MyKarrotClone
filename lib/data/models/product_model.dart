import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_model.freezed.dart';
part 'product_model.g.dart';

/// Product Model - 상품 정보
@freezed
class ProductModel with _$ProductModel {
  const factory ProductModel({
    required String id,
    required String sellerId,
    required String title,
    required int price,
    required String location,
    required String timeAgo,
    required List<String> images,
    required int likes,
    required int chats,
    required int views,
    required String status, // 'available', 'reserved', 'sold'
    required DateTime createdAt,
    required DateTime updatedAt,
    String? category,
    String? description,
  }) = _ProductModel;

  factory ProductModel.fromJson(Map<String, dynamic> json) =>
      _$ProductModelFromJson(json);
}
