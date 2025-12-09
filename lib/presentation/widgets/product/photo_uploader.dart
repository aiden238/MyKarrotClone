import 'package:flutter/material.dart';

/// PhotoUploader - 사진 업로더 위젯
/// 
/// 이미지 선택 및 미리보기
class PhotoUploader extends StatelessWidget {
  final List<String> selectedImages;
  final VoidCallback onAddImage;
  final ValueChanged<int> onRemoveImage;
  final int maxImages;

  const PhotoUploader({
    Key? key,
    required this.selectedImages,
    required this.onAddImage,
    required this.onRemoveImage,
    this.maxImages = 10,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          _buildUploadButton(),
          if (selectedImages.isNotEmpty) ...[
            const SizedBox(width: 12),
            Expanded(child: _buildImagePreviews()),
          ],
        ],
      ),
    );
  }

  Widget _buildUploadButton() {
    return InkWell(
      onTap: onAddImage,
      child: Container(
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          color: const Color(0xFFF3F4F6),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFE5E7EB)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.camera_alt,
              size: 28,
              color: Color(0xFF9CA3AF),
            ),
            const SizedBox(height: 4),
            Text(
              '${selectedImages.length}/$maxImages',
              style: const TextStyle(
                fontSize: 13,
                color: Color(0xFF6B7280),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImagePreviews() {
    return SizedBox(
      height: 80,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: selectedImages.length,
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.only(right: 8),
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    selectedImages[index],
                    width: 80,
                    height: 80,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: 80,
                        height: 80,
                        color: const Color(0xFFE5E7EB),
                        child: const Icon(Icons.image, color: Colors.grey),
                      );
                    },
                  ),
                ),
                Positioned(
                  top: 4,
                  right: 4,
                  child: GestureDetector(
                    onTap: () => onRemoveImage(index),
                    child: Container(
                      width: 24,
                      height: 24,
                      decoration: const BoxDecoration(
                        color: Colors.black54,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.close,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
