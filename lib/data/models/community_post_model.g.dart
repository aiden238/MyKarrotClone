// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'community_post_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CommunityPostModelImpl _$$CommunityPostModelImplFromJson(
        Map<String, dynamic> json) =>
    _$CommunityPostModelImpl(
      id: json['id'] as String,
      category: json['category'] as String,
      title: json['title'] as String,
      content: json['content'] as String,
      location: json['location'] as String,
      timeAgo: json['timeAgo'] as String,
      likes: (json['likes'] as num).toInt(),
      comments: (json['comments'] as num).toInt(),
      views: (json['views'] as num).toInt(),
      hasImage: json['hasImage'] as bool,
      authorId: json['authorId'] as String,
      authorName: json['authorName'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      images:
          (json['images'] as List<dynamic>?)?.map((e) => e as String).toList(),
    );

Map<String, dynamic> _$$CommunityPostModelImplToJson(
        _$CommunityPostModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'category': instance.category,
      'title': instance.title,
      'content': instance.content,
      'location': instance.location,
      'timeAgo': instance.timeAgo,
      'likes': instance.likes,
      'comments': instance.comments,
      'views': instance.views,
      'hasImage': instance.hasImage,
      'authorId': instance.authorId,
      'authorName': instance.authorName,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'images': instance.images,
    };
