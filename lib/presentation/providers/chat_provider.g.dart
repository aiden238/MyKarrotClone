// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$chatRepositoryHash() => r'7956fc1edca9bb8f22bf4cb09bc189b02b36af89';

/// Chat Repository Provider
///
/// Copied from [chatRepository].
@ProviderFor(chatRepository)
final chatRepositoryProvider = AutoDisposeProvider<ChatRepository>.internal(
  chatRepository,
  name: r'chatRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$chatRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef ChatRepositoryRef = AutoDisposeProviderRef<ChatRepository>;
String _$messageStreamHash() => r'51f3d14a80c9a624c548324b0756bc909ba5c396';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// Message Stream Provider (실시간)
///
/// Copied from [messageStream].
@ProviderFor(messageStream)
const messageStreamProvider = MessageStreamFamily();

/// Message Stream Provider (실시간)
///
/// Copied from [messageStream].
class MessageStreamFamily extends Family<AsyncValue<MessageModel>> {
  /// Message Stream Provider (실시간)
  ///
  /// Copied from [messageStream].
  const MessageStreamFamily();

  /// Message Stream Provider (실시간)
  ///
  /// Copied from [messageStream].
  MessageStreamProvider call(
    String chatRoomId,
  ) {
    return MessageStreamProvider(
      chatRoomId,
    );
  }

  @override
  MessageStreamProvider getProviderOverride(
    covariant MessageStreamProvider provider,
  ) {
    return call(
      provider.chatRoomId,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'messageStreamProvider';
}

/// Message Stream Provider (실시간)
///
/// Copied from [messageStream].
class MessageStreamProvider extends AutoDisposeStreamProvider<MessageModel> {
  /// Message Stream Provider (실시간)
  ///
  /// Copied from [messageStream].
  MessageStreamProvider(
    String chatRoomId,
  ) : this._internal(
          (ref) => messageStream(
            ref as MessageStreamRef,
            chatRoomId,
          ),
          from: messageStreamProvider,
          name: r'messageStreamProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$messageStreamHash,
          dependencies: MessageStreamFamily._dependencies,
          allTransitiveDependencies:
              MessageStreamFamily._allTransitiveDependencies,
          chatRoomId: chatRoomId,
        );

  MessageStreamProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.chatRoomId,
  }) : super.internal();

  final String chatRoomId;

  @override
  Override overrideWith(
    Stream<MessageModel> Function(MessageStreamRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: MessageStreamProvider._internal(
        (ref) => create(ref as MessageStreamRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        chatRoomId: chatRoomId,
      ),
    );
  }

  @override
  AutoDisposeStreamProviderElement<MessageModel> createElement() {
    return _MessageStreamProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is MessageStreamProvider && other.chatRoomId == chatRoomId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, chatRoomId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin MessageStreamRef on AutoDisposeStreamProviderRef<MessageModel> {
  /// The parameter `chatRoomId` of this provider.
  String get chatRoomId;
}

class _MessageStreamProviderElement
    extends AutoDisposeStreamProviderElement<MessageModel>
    with MessageStreamRef {
  _MessageStreamProviderElement(super.provider);

  @override
  String get chatRoomId => (origin as MessageStreamProvider).chatRoomId;
}

String _$chatRoomListHash() => r'a69786cdb9f8d83253d75dea403b182c35a2e9d6';

abstract class _$ChatRoomList
    extends BuildlessAutoDisposeAsyncNotifier<List<ChatRoomModel>> {
  late final String userId;

  FutureOr<List<ChatRoomModel>> build(
    String userId,
  );
}

/// Chat Room List Provider
///
/// Copied from [ChatRoomList].
@ProviderFor(ChatRoomList)
const chatRoomListProvider = ChatRoomListFamily();

/// Chat Room List Provider
///
/// Copied from [ChatRoomList].
class ChatRoomListFamily extends Family<AsyncValue<List<ChatRoomModel>>> {
  /// Chat Room List Provider
  ///
  /// Copied from [ChatRoomList].
  const ChatRoomListFamily();

  /// Chat Room List Provider
  ///
  /// Copied from [ChatRoomList].
  ChatRoomListProvider call(
    String userId,
  ) {
    return ChatRoomListProvider(
      userId,
    );
  }

  @override
  ChatRoomListProvider getProviderOverride(
    covariant ChatRoomListProvider provider,
  ) {
    return call(
      provider.userId,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'chatRoomListProvider';
}

/// Chat Room List Provider
///
/// Copied from [ChatRoomList].
class ChatRoomListProvider extends AutoDisposeAsyncNotifierProviderImpl<
    ChatRoomList, List<ChatRoomModel>> {
  /// Chat Room List Provider
  ///
  /// Copied from [ChatRoomList].
  ChatRoomListProvider(
    String userId,
  ) : this._internal(
          () => ChatRoomList()..userId = userId,
          from: chatRoomListProvider,
          name: r'chatRoomListProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$chatRoomListHash,
          dependencies: ChatRoomListFamily._dependencies,
          allTransitiveDependencies:
              ChatRoomListFamily._allTransitiveDependencies,
          userId: userId,
        );

  ChatRoomListProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.userId,
  }) : super.internal();

  final String userId;

  @override
  FutureOr<List<ChatRoomModel>> runNotifierBuild(
    covariant ChatRoomList notifier,
  ) {
    return notifier.build(
      userId,
    );
  }

  @override
  Override overrideWith(ChatRoomList Function() create) {
    return ProviderOverride(
      origin: this,
      override: ChatRoomListProvider._internal(
        () => create()..userId = userId,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        userId: userId,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<ChatRoomList, List<ChatRoomModel>>
      createElement() {
    return _ChatRoomListProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ChatRoomListProvider && other.userId == userId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, userId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin ChatRoomListRef
    on AutoDisposeAsyncNotifierProviderRef<List<ChatRoomModel>> {
  /// The parameter `userId` of this provider.
  String get userId;
}

class _ChatRoomListProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<ChatRoomList,
        List<ChatRoomModel>> with ChatRoomListRef {
  _ChatRoomListProviderElement(super.provider);

  @override
  String get userId => (origin as ChatRoomListProvider).userId;
}

String _$messageListHash() => r'3f97ab81e7808ff3b5bd5dab40f8e5e48ee6ced2';

abstract class _$MessageList
    extends BuildlessAutoDisposeAsyncNotifier<List<MessageModel>> {
  late final String chatRoomId;

  FutureOr<List<MessageModel>> build(
    String chatRoomId,
  );
}

/// Message List Provider
///
/// Copied from [MessageList].
@ProviderFor(MessageList)
const messageListProvider = MessageListFamily();

/// Message List Provider
///
/// Copied from [MessageList].
class MessageListFamily extends Family<AsyncValue<List<MessageModel>>> {
  /// Message List Provider
  ///
  /// Copied from [MessageList].
  const MessageListFamily();

  /// Message List Provider
  ///
  /// Copied from [MessageList].
  MessageListProvider call(
    String chatRoomId,
  ) {
    return MessageListProvider(
      chatRoomId,
    );
  }

  @override
  MessageListProvider getProviderOverride(
    covariant MessageListProvider provider,
  ) {
    return call(
      provider.chatRoomId,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'messageListProvider';
}

/// Message List Provider
///
/// Copied from [MessageList].
class MessageListProvider extends AutoDisposeAsyncNotifierProviderImpl<
    MessageList, List<MessageModel>> {
  /// Message List Provider
  ///
  /// Copied from [MessageList].
  MessageListProvider(
    String chatRoomId,
  ) : this._internal(
          () => MessageList()..chatRoomId = chatRoomId,
          from: messageListProvider,
          name: r'messageListProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$messageListHash,
          dependencies: MessageListFamily._dependencies,
          allTransitiveDependencies:
              MessageListFamily._allTransitiveDependencies,
          chatRoomId: chatRoomId,
        );

  MessageListProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.chatRoomId,
  }) : super.internal();

  final String chatRoomId;

  @override
  FutureOr<List<MessageModel>> runNotifierBuild(
    covariant MessageList notifier,
  ) {
    return notifier.build(
      chatRoomId,
    );
  }

  @override
  Override overrideWith(MessageList Function() create) {
    return ProviderOverride(
      origin: this,
      override: MessageListProvider._internal(
        () => create()..chatRoomId = chatRoomId,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        chatRoomId: chatRoomId,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<MessageList, List<MessageModel>>
      createElement() {
    return _MessageListProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is MessageListProvider && other.chatRoomId == chatRoomId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, chatRoomId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin MessageListRef
    on AutoDisposeAsyncNotifierProviderRef<List<MessageModel>> {
  /// The parameter `chatRoomId` of this provider.
  String get chatRoomId;
}

class _MessageListProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<MessageList,
        List<MessageModel>> with MessageListRef {
  _MessageListProviderElement(super.provider);

  @override
  String get chatRoomId => (origin as MessageListProvider).chatRoomId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
