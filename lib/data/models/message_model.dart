import 'package:freezed_annotation/freezed_annotation.dart';

part 'message_model.freezed.dart';
part 'message_model.g.dart';

/// Message Model - 채팅 메시지
@freezed
class MessageModel with _$MessageModel {
  const factory MessageModel({
    required String id,
    required String chatRoomId,
    required String senderId,
    required String content,
    String? imageUrl,
    required bool isRead,
    required DateTime createdAt,
  }) = _MessageModel;

  factory MessageModel.fromJson(Map<String, dynamic> json) =>
      _$MessageModelFromJson(json);
}
