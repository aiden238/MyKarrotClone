import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

/// User Model - 사용자 정보
@freezed
class UserModel with _$UserModel {
  const factory UserModel({
    required String id,
    required String email,
    String? displayName,
    String? profileImage,
    String? phone,
    required String location,
    required double mannerTemp, // 매너온도 (기본 36.5)
    required int rating,
    required DateTime createdAt,
    DateTime? lastLoginAt,
    @Default(false) bool isVerified,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}
