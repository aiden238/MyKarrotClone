import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../config/theme/colors.dart';

/// 채팅방 화면
/// Supabase Realtime으로 실시간 메시지 구현
/// StreamBuilder 패턴 사용
class ChatRoomScreen extends StatefulWidget {
  final String chatRoomId;
  final String contactName;
  final String contactLocation;
  final String? contactAvatar;
  final bool isVerified;
  final Map<String, dynamic>? product; // 연결된 상품 정보 (선택사항)

  const ChatRoomScreen({
    Key? key,
    required this.chatRoomId,
    required this.contactName,
    required this.contactLocation,
    this.contactAvatar,
    this.isVerified = false,
    this.product,
  }) : super(key: key);

  @override
  State<ChatRoomScreen> createState() => _ChatRoomScreenState();
}

class _ChatRoomScreenState extends State<ChatRoomScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  // TODO: Supabase에서 메시지 로드
  // StreamBuilder로 실시간 구독
  final List<Map<String, dynamic>> _mockMessages = [
    {
      'id': '1',
      'text': '안녕하세요! 이 상품 아직 판매중이신가요?',
      'isMine': false,
      'time': DateTime.now().subtract(const Duration(hours: 1)),
    },
    {
      'id': '2',
      'text': '네! 판매중입니다!',
      'isMine': true,
      'time': DateTime.now().subtract(const Duration(minutes: 59)),
    },
    {
      'id': '3',
      'text': '혹시 그러면 직거래 가능할까요?',
      'isMine': false,
      'time': DateTime.now().subtract(const Duration(minutes: 58)),
    },
    {
      'id': '4',
      'text': '네 가능합니다. 역삼역 근처에서 만나시겠어요?',
      'isMine': true,
      'time': DateTime.now().subtract(const Duration(minutes: 57)),
    },
  ];

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: _buildAppBar(),
      body: Column(
        children: [
          // Product Info Strip (상품이 있을 경우만 표시)
          if (widget.product != null) _buildProductStrip(),

          // Messages List
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              itemCount: _mockMessages.length + 1, // +1 for date divider
              itemBuilder: (context, index) {
                if (index == 0) {
                  return _buildDateDivider();
                }

                final message = _mockMessages[index - 1];
                return _buildMessageBubble(message);
              },
            ),
          ),

          // Input Bar
          _buildInputBar(),
        ],
      ),
    );
  }

  /// AppBar
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.black),
        onPressed: () => Navigator.pop(context),
      ),
      title: Row(
        children: [
          // Avatar
          CircleAvatar(
            radius: 20,
            backgroundImage: widget.contactAvatar != null
                ? NetworkImage(widget.contactAvatar!)
                : null,
            backgroundColor: const Color(0xFFE5E7EB),
            child: widget.contactAvatar == null
                ? const Icon(Icons.person, color: Color(0xFF9CA3AF))
                : null,
          ),

          const SizedBox(width: 12),

          // Name & Location
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      widget.contactName,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                    if (widget.isVerified) ...[
                      const SizedBox(width: 4),
                      _buildVerifiedBadge(),
                    ],
                  ],
                ),
                Text(
                  widget.contactLocation,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF6B7280),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.more_vert, color: Colors.black),
          onPressed: () {
            // TODO: 더보기 메뉴 (신고, 차단 등)
          },
        ),
      ],
    );
  }

  /// Verified Badge
  Widget _buildVerifiedBadge() {
    return Container(
      width: 14,
      height: 14,
      decoration: const BoxDecoration(
        color: Color(0xFF10B981),
        shape: BoxShape.circle,
      ),
      child: const Icon(
        Icons.check,
        size: 10,
        color: Colors.white,
      ),
    );
  }

  /// Product Info Strip
  Widget _buildProductStrip() {
    final product = widget.product!;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: const BoxDecoration(
        color: Color(0xFFF9FAFB),
        border: Border(
          top: BorderSide(color: Color(0xFFE5E7EB), width: 1),
          bottom: BorderSide(color: Color(0xFFE5E7EB), width: 1),
        ),
      ),
      child: Row(
        children: [
          // Product Image
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              product['image'] ?? '',
              width: 48,
              height: 48,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 48,
                  height: 48,
                  color: const Color(0xFFE5E7EB),
                  child: const Icon(Icons.image, color: Colors.grey),
                );
              },
            ),
          ),

          const SizedBox(width: 12),

          // Product Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product['title'] ?? '',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  product['price'] ?? '',
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF6B7280),
                  ),
                ),
              ],
            ),
          ),

          // Status Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: const Color(0xFFE5E7EB)),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Text(
              '판매중',
              style: TextStyle(
                fontSize: 12,
                color: Color(0xFF6B7280),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Date Divider
  Widget _buildDateDivider() {
    final now = DateTime.now();
    final dateFormat = DateFormat('yyyy년 M월 d일', 'ko_KR');

    return Center(
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 16),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: BoxDecoration(
          color: const Color(0xFFE5E7EB),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(
          dateFormat.format(now),
          style: const TextStyle(
            fontSize: 12,
            color: Color(0xFF6B7280),
          ),
        ),
      ),
    );
  }

  /// Message Bubble
  Widget _buildMessageBubble(Map<String, dynamic> message) {
    final isMine = message['isMine'] as bool;
    final text = message['text'] as String;
    final time = message['time'] as DateTime;
    final timeFormat = DateFormat('a h:mm', 'ko_KR');

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment:
            isMine ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (isMine) ...[
            // Time (for my messages)
            Padding(
              padding: const EdgeInsets.only(right: 8, bottom: 4),
              child: Text(
                timeFormat.format(time),
                style: const TextStyle(
                  fontSize: 11,
                  color: Color(0xFF9CA3AF),
                ),
              ),
            ),
          ],

          // Message Bubble
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: isMine ? KarrotColors.primary : Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(16),
                  topRight: const Radius.circular(16),
                  bottomLeft: isMine
                      ? const Radius.circular(16)
                      : const Radius.circular(4),
                  bottomRight: isMine
                      ? const Radius.circular(4)
                      : const Radius.circular(16),
                ),
              ),
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 15,
                  color: isMine ? Colors.white : const Color(0xFF111827),
                  height: 1.4,
                ),
              ),
            ),
          ),

          if (!isMine) ...[
            // Time (for other's messages)
            Padding(
              padding: const EdgeInsets.only(left: 8, bottom: 4),
              child: Text(
                timeFormat.format(time),
                style: const TextStyle(
                  fontSize: 11,
                  color: Color(0xFF9CA3AF),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  /// Input Bar
  Widget _buildInputBar() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: Color(0xFFE5E7EB), width: 1),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: SafeArea(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            // Plus Button (for attachments)
            IconButton(
              icon: const Icon(Icons.add, color: Color(0xFF9CA3AF)),
              onPressed: () {
                // TODO: 이미지/파일 첨부
              },
            ),

            const SizedBox(width: 8),

            // Text Input
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F4F6),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: TextField(
                  controller: _messageController,
                  decoration: const InputDecoration(
                    hintText: '메시지를 입력하세요',
                    hintStyle: TextStyle(
                      fontSize: 15,
                      color: Color(0xFF9CA3AF),
                    ),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                  style: const TextStyle(
                    fontSize: 15,
                    color: Color(0xFF111827),
                  ),
                  maxLines: null,
                  textInputAction: TextInputAction.send,
                  onSubmitted: (value) => _sendMessage(),
                ),
              ),
            ),

            const SizedBox(width: 8),

            // Send Button
            GestureDetector(
              onTap: _sendMessage,
              child: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: _messageController.text.isNotEmpty
                      ? KarrotColors.primary
                      : const Color(0xFFE5E7EB),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.send,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Send Message
  void _sendMessage() {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _mockMessages.add({
        'id': DateTime.now().millisecondsSinceEpoch.toString(),
        'text': text,
        'isMine': true,
        'time': DateTime.now(),
      });
      _messageController.clear();
    });

    // Scroll to bottom
    Future.delayed(const Duration(milliseconds: 100), () {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });

    // TODO: Supabase에 메시지 저장
    // await supabase.from('messages').insert({
    //   'chat_room_id': widget.chatRoomId,
    //   'sender_id': currentUserId,
    //   'content': text,
    //   'created_at': DateTime.now().toIso8601String(),
    // });

    // Mock response (시뮬레이션)
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        setState(() {
          _mockMessages.add({
            'id': DateTime.now().millisecondsSinceEpoch.toString(),
            'text': '네 좋습니다!',
            'isMine': false,
            'time': DateTime.now(),
          });
        });

        Future.delayed(const Duration(milliseconds: 100), () {
          _scrollController.animateTo(
            _scrollController.position.maxScrollExtent,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
          );
        });
      }
    });
  }
}
