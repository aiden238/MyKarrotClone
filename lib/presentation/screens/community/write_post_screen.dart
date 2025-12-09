import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import '../../../config/theme/colors.dart';
import '../../../data/models/community_post_model.dart';

class WritePostScreen extends StatefulWidget {
  const WritePostScreen({super.key});

  @override
  State<WritePostScreen> createState() => _WritePostScreenState();
}

class _WritePostScreenState extends State<WritePostScreen> {
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  String _selectedCategory = '동네질문';
  bool _isUploading = false;
  List<String> _selectedImages = [];

  final List<String> _categories = [
    '동네질문',
    '동네맛집',
    '동네사진',
    '분실/실종',
    '사건사고',
    '일상',
  ];

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  Future<void> _pickImages() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.image,
        allowMultiple: true,
      );

      if (result != null && result.files.isNotEmpty) {
        setState(() {
          for (var file in result.files) {
            if (_selectedImages.length >= 10) break;
            
            if (file.bytes != null) {
              final String base64Image = 'data:image/png;base64,${file.bytes.toString()}';
              _selectedImages.add(base64Image);
            } else if (file.path != null) {
              _selectedImages.add(file.path!);
            }
          }
        });
        
        if (_selectedImages.length >= 10) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('사진은 최대 10장까지 등록 가능합니다')),
          );
        }
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('이미지 선택 실패: $e')),
      );
    }
  }

  void _removeImage(int index) {
    setState(() {
      _selectedImages.removeAt(index);
    });
  }

  Future<void> _submitPost() async {
    if (_titleController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('제목을 입력해주세요')),
      );
      return;
    }

    if (_contentController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('내용을 입력해주세요')),
      );
      return;
    }

    setState(() => _isUploading = true);

    try {
      // TODO: Supabase에 게시글 저장
      await Future.delayed(const Duration(seconds: 1)); // 임시 딜레이

      final newPost = CommunityPostModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        category: _selectedCategory,
        title: _titleController.text.trim(),
        content: _contentController.text.trim(),
        location: '역삼동',
        timeAgo: '방금 전',
        likes: 0,
        comments: 0,
        views: 0,
        hasImage: _selectedImages.isNotEmpty,
        authorId: 'current_user_id',
        authorName: '당근유저',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        images: _selectedImages.isNotEmpty ? _selectedImages : null,
      );

      if (mounted) {
        Navigator.pop(context, newPost);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('게시글이 등록되었습니다')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('게시글 등록 실패: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isUploading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.close, color: Colors.black),
        ),
        title: const Text(
          '글쓰기',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          TextButton(
            onPressed: _isUploading ? null : _submitPost,
            child: _isUploading
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text(
                    '완료',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 카테고리 선택
            const Text(
              '카테고리',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Color(0xFF666666),
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFFE0E0E0)),
                borderRadius: BorderRadius.circular(8),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedCategory,
                  isExpanded: true,
                  icon: const Icon(Icons.arrow_drop_down),
                  items: _categories.map((category) {
                    return DropdownMenuItem(
                      value: category,
                      child: Text(category),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _selectedCategory = value);
                    }
                  },
                ),
              ),
            ),
            const SizedBox(height: 24),
            // 제목 입력
            TextField(
              controller: _titleController,
              maxLength: 100,
              decoration: const InputDecoration(
                hintText: '제목을 입력하세요',
                hintStyle: TextStyle(color: Color(0xFFCCCCCC)),
                border: InputBorder.none,
                counterText: '',
              ),
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Divider(height: 1),
            const SizedBox(height: 16),
            // 내용 입력
            TextField(
              controller: _contentController,
              maxLines: 15,
              maxLength: 3000,
              decoration: const InputDecoration(
                hintText: '내용을 입력하세요\n\n- 동네 이웃에게 도움을 요청하거나\n- 맛집을 소개하거나\n- 우리 동네 소식을 알려보세요',
                hintStyle: TextStyle(
                  color: Color(0xFFCCCCCC),
                  height: 1.5,
                ),
                border: InputBorder.none,
              ),
              style: const TextStyle(
                fontSize: 16,
                height: 1.6,
              ),
            ),
            const SizedBox(height: 16),
            // 이미지 업로드 섹션
            if (_selectedImages.isNotEmpty)
              SizedBox(
                height: 100,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _selectedImages.length,
                  itemBuilder: (context, index) {
                    return Container(
                      margin: const EdgeInsets.only(right: 8),
                      child: Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              _selectedImages[index],
                              width: 100,
                              height: 100,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Positioned(
                            top: 4,
                            right: 4,
                            child: GestureDetector(
                              onTap: () => _removeImage(index),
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
              ),
            if (_selectedImages.isNotEmpty) const SizedBox(height: 16),
            // 이미지 추가 버튼
            OutlinedButton.icon(
              onPressed: _selectedImages.length < 10 ? _pickImages : null,
              icon: const Icon(Icons.image_outlined),
              label: Text('사진 추가 (${_selectedImages.length}/10)'),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.black54,
                side: const BorderSide(color: Color(0xFFE0E0E0)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
