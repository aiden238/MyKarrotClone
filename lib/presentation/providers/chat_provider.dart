import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/repositories/chat_repository.dart';
import '../../data/models/chat_room_model.dart';
import '../../data/models/message_model.dart';

part 'chat_provider.g.dart';

/// Chat Repository Provider
@riverpod
ChatRepository chatRepository(ChatRepositoryRef ref) {
  return ChatRepository();
}

/// Chat Room List Provider
@riverpod
class ChatRoomList extends _$ChatRoomList {
  @override
  Future<List<ChatRoomModel>> build(String userId) async {
    final repository = ref.watch(chatRepositoryProvider);
    return await repository.getChatRooms(userId);
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repository = ref.read(chatRepositoryProvider);
      return await repository.getChatRooms(userId);
    });
  }
}

/// Message List Provider
@riverpod
class MessageList extends _$MessageList {
  @override
  Future<List<MessageModel>> build(String chatRoomId) async {
    final repository = ref.watch(chatRepositoryProvider);
    return await repository.getMessages(chatRoomId);
  }

  Future<void> sendMessage(String senderId, String content) async {
    final repository = ref.read(chatRepositoryProvider);
    await repository.sendMessage(
      chatRoomId: chatRoomId,
      senderId: senderId,
      content: content,
    );
    await refresh();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repository = ref.read(chatRepositoryProvider);
      return await repository.getMessages(chatRoomId);
    });
  }
}

/// Message Stream Provider (실시간)
@riverpod
Stream<MessageModel> messageStream(
  MessageStreamRef ref,
  String chatRoomId,
) {
  final repository = ref.watch(chatRepositoryProvider);
  return repository.subscribeToMessages(chatRoomId);
}
