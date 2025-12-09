import '../models/chat_room_model.dart';
import '../models/message_model.dart';
import '../../config/supabase_config.dart';

/// Chat Repository - 채팅 CRUD 및 실시간 구독
class ChatRepository {
  final _supabase = SupabaseConfig.client;

  // 채팅방 목록 조회
  Future<List<ChatRoomModel>> getChatRooms(String userId) async {
    final response = await _supabase
        .from('chat_rooms')
        .select('*')
        .or('sender_id.eq.$userId,recipient_id.eq.$userId')
        .order('updated_at', ascending: false);

    return (response as List)
        .map((json) => ChatRoomModel.fromJson(json))
        .toList();
  }

  // 채팅방 생성 또는 가져오기
  Future<ChatRoomModel> getOrCreateChatRoom({
    required String productId,
    required String senderId,
    required String recipientId,
  }) async {
    // 기존 채팅방 확인
    final existing = await _supabase
        .from('chat_rooms')
        .select()
        .eq('product_id', productId)
        .or('sender_id.eq.$senderId,sender_id.eq.$recipientId')
        .or('recipient_id.eq.$recipientId,recipient_id.eq.$senderId')
        .maybeSingle();

    if (existing != null) {
      return ChatRoomModel.fromJson(existing);
    }

    // 새 채팅방 생성
    final response = await _supabase
        .from('chat_rooms')
        .insert({
          'product_id': productId,
          'sender_id': senderId,
          'recipient_id': recipientId,
        })
        .select()
        .single();

    return ChatRoomModel.fromJson(response);
  }

  // 메시지 목록 조회
  Future<List<MessageModel>> getMessages(String chatRoomId) async {
    final response = await _supabase
        .from('messages')
        .select('*')
        .eq('chat_room_id', chatRoomId)
        .order('created_at', ascending: true);

    return (response as List)
        .map((json) => MessageModel.fromJson(json))
        .toList();
  }

  // 메시지 전송
  Future<MessageModel> sendMessage({
    required String chatRoomId,
    required String senderId,
    required String content,
    String? imageUrl,
  }) async {
    final response = await _supabase
        .from('messages')
        .insert({
          'chat_room_id': chatRoomId,
          'sender_id': senderId,
          'content': content,
          'image_url': imageUrl,
        })
        .select()
        .single();

    return MessageModel.fromJson(response);
  }

  // 메시지 실시간 구독
  Stream<MessageModel> subscribeToMessages(String chatRoomId) {
    return _supabase
        .from('messages')
        .stream(primaryKey: ['id'])
        .eq('chat_room_id', chatRoomId)
        .order('created_at')
        .map((data) => MessageModel.fromJson(data.first));
  }

  // 읽음 처리
  Future<void> markAsRead(String chatRoomId, String userId) async {
    await _supabase
        .from('messages')
        .update({'is_read': true})
        .eq('chat_room_id', chatRoomId)
        .neq('sender_id', userId);
  }
}
