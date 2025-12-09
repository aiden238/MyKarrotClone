import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../config/theme/colors.dart';
import '../../../data/models/message_model.dart';

/// MessageBubble - 채팅 메시지 버블 위젯
/// 
/// 내 메시지와 상대 메시지 구분
class MessageBubble extends StatelessWidget {
  final MessageModel message;
  final bool isMine;

  const MessageBubble({
    Key? key,
    required this.message,
    required this.isMine,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final timeFormat = DateFormat('a h:mm', 'ko_KR');

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment:
            isMine ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (isMine) _buildTime(timeFormat),
          Flexible(child: _buildBubble()),
          if (!isMine) _buildTime(timeFormat),
        ],
      ),
    );
  }

  Widget _buildTime(DateFormat timeFormat) {
    return Padding(
      padding: EdgeInsets.only(
        right: isMine ? 8 : 0,
        left: isMine ? 0 : 8,
        bottom: 4,
      ),
      child: Text(
        timeFormat.format(message.createdAt),
        style: const TextStyle(
          fontSize: 11,
          color: Color(0xFF9CA3AF),
        ),
      ),
    );
  }

  Widget _buildBubble() {
    return Container(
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
        message.content,
        style: TextStyle(
          fontSize: 15,
          color: isMine ? Colors.white : const Color(0xFF111827),
          height: 1.4,
        ),
      ),
    );
  }
}
