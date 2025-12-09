import 'package:flutter/material.dart';
import '../../../config/theme/colors.dart';

/// ChatInputBar - 채팅 입력창 위젯
/// 
/// 메시지 입력, 첨부, 전송 기능
class ChatInputBar extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSend;
  final VoidCallback? onAttachment;

  const ChatInputBar({
    Key? key,
    required this.controller,
    required this.onSend,
    this.onAttachment,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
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
            // Attachment Button
            IconButton(
              icon: const Icon(Icons.add, color: Color(0xFF9CA3AF)),
              onPressed: onAttachment,
            ),
            const SizedBox(width: 8),
            
            // Text Input
            Expanded(child: _buildTextField()),
            
            const SizedBox(width: 8),
            
            // Send Button
            _buildSendButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F4F6),
        borderRadius: BorderRadius.circular(24),
      ),
      child: TextField(
        controller: controller,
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
        onSubmitted: (value) => onSend(),
      ),
    );
  }

  Widget _buildSendButton() {
    return GestureDetector(
      onTap: controller.text.isNotEmpty ? onSend : null,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: controller.text.isNotEmpty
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
    );
  }
}
