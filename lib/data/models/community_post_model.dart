import 'package:freezed_annotation/freezed_annotation.dart';

part 'community_post_model.freezed.dart';
part 'community_post_model.g.dart';

@freezed
class CommunityPostModel with _$CommunityPostModel {
  const factory CommunityPostModel({
    required String id,
    required String category,
    required String title,
    required String content,
    required String location,
    required String timeAgo,
    required int likes,
    required int comments,
    required int views,
    required bool hasImage,
    required String authorId,
    required String authorName,
    required DateTime createdAt,
    required DateTime updatedAt,
    List<String>? images,
  }) = _CommunityPostModel;

  factory CommunityPostModel.fromJson(Map<String, dynamic> json) =>
      _$CommunityPostModelFromJson(json);
}
