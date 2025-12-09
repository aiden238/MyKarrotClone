import 'package:flutter/material.dart';

/// ImageGallery - 이미지 갤러리 위젯
/// 
/// PageView로 여러 이미지 스와이프 가능
class ImageGallery extends StatelessWidget {
  final List<String> images;
  final String? heroTag;

  const ImageGallery({
    Key? key,
    required this.images,
    this.heroTag,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final widget = Container(
      color: const Color(0xFFF1F3F5),
      child: PageView.builder(
        itemCount: images.length,
        itemBuilder: (context, index) {
          return Image.network(
            images[index],
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                color: const Color(0xFFF1F3F5),
                child: const Icon(Icons.image, size: 80, color: Colors.grey),
              );
            },
          );
        },
      ),
    );

    return heroTag != null ? Hero(tag: heroTag!, child: widget) : widget;
  }
}
