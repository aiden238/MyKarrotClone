import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:file_picker/file_picker.dart';
import '../../../config/theme/colors.dart';
import '../../../data/models/product_model.dart';

/// 중고물품 등록 화면
/// 이미지 업로드, 제목, 카테고리, 가격, 설명 입력
class WriteProductScreen extends StatefulWidget {
  const WriteProductScreen({Key? key}) : super(key: key);

  @override
  State<WriteProductScreen> createState() => _WriteProductScreenState();
}

class _WriteProductScreenState extends State<WriteProductScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  String _selectedCategory = '';
  bool _isFree = false;
  bool _isNegotiable = false;
  bool _isPriceSuggestion = false;
  bool _showInNeighborhood = true;
  List<String> _selectedImages = [];

  @override
  void dispose() {
    _titleController.dispose();
    _priceController.dispose();
    _descriptionController.dispose();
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
          // 최대 10개까지만 추가
          for (var file in result.files) {
            if (_selectedImages.length >= 10) break;
            
            if (file.bytes != null) {
              // Web에서는 bytes를 base64로 변환하여 사용
              final String base64Image = 'data:image/png;base64,${file.bytes.toString()}';
              _selectedImages.add(base64Image);
            } else if (file.path != null) {
              // 모바일에서는 path 사용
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

  Future<void> _submitProduct() async {
    if (_titleController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('제목을 입력해주세요')),
      );
      return;
    }

    if (!_isFree && _priceController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('가격을 입력해주세요')),
      );
      return;
    }

    try {
      // TODO: Supabase에 상품 저장
      final newProduct = ProductModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        sellerId: 'current_user_id',
        title: _titleController.text.trim(),
        price: _isFree ? 0 : int.tryParse(_priceController.text.replaceAll(',', '')) ?? 0,
        images: _selectedImages.isEmpty ? [] : _selectedImages,
        location: '역삼동',
        timeAgo: '방금 전',
        likes: 0,
        chats: 0,
        views: 0,
        status: 'available',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        category: _selectedCategory.isEmpty ? '기타' : _selectedCategory,
        description: _descriptionController.text.trim(),
      );

      if (mounted) {
        Navigator.pop(context, newProduct);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('상품이 등록되었습니다')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('상품 등록 실패: $e')),
        );
      }
    }
  }

  bool get canSubmit => _titleController.text.isNotEmpty &&
      (_isFree || _priceController.text.isNotEmpty);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: ListView(
        children: [
          // Photo Upload Section
          _buildPhotoUploadSection(),

          const Divider(height: 1, thickness: 1, color: Color(0xFFF1F3F5)),

          // Title Input
          _buildTitleInput(),

          const Divider(height: 1, thickness: 1, color: Color(0xFFF1F3F5)),

          // Category Selection
          _buildCategorySelector(),

          const Divider(height: 1, thickness: 1, color: Color(0xFFF1F3F5)),

          // Price Input
          _buildPriceInput(),

          const Divider(height: 1, thickness: 1, color: Color(0xFFF1F3F5)),

          // Price Suggestion Toggle
          _buildPriceSuggestionToggle(),

          const Divider(height: 1, thickness: 1, color: Color(0xFFF1F3F5)),

          // Description Input
          _buildDescriptionInput(),

          const Divider(height: 8, thickness: 8, color: Color(0xFFF1F3F5)),

          // Additional Options
          _buildAdditionalOptions(),

          const Divider(height: 1, thickness: 1, color: Color(0xFFF1F3F5)),

          // Transaction Location
          _buildTransactionLocation(),

          const Divider(height: 8, thickness: 8, color: Color(0xFFF1F3F5)),

          // Show in Neighborhood Toggle
          _buildShowInNeighborhoodToggle(),

          const SizedBox(height: 80), // Bottom button 여유
        ],
      ),

      // Submit Button
      bottomNavigationBar: _buildBottomButton(canSubmit),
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
      title: const Text(
        '중고물품 올리기',
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: Colors.black,
        ),
      ),
      actions: [
        TextButton(
          onPressed: canSubmit ? _submitProduct : null,
          child: Text(
            '완료',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: canSubmit ? KarrotColors.primary : const Color(0xFF9CA3AF),
            ),
          ),
        ),
      ],
    );
  }

  /// Photo Upload Section
  Widget _buildPhotoUploadSection() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          // Upload Button
          InkWell(
            onTap: _pickImages,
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
                    '${_selectedImages.length}/10',
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Image Previews (if any)
          if (_selectedImages.isNotEmpty)
            Expanded(
              child: SizedBox(
                height: 80,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.only(left: 12),
                  itemCount: _selectedImages.length,
                  itemBuilder: (context, index) {
                    return Container(
                      margin: const EdgeInsets.only(right: 8),
                      child: Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.network(
                              _selectedImages[index],
                              width: 80,
                              height: 80,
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
            ),
        ],
      ),
    );
  }

  /// Title Input
  Widget _buildTitleInput() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '제목',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _titleController,
            decoration: const InputDecoration(
              hintText: '제목을 입력하세요',
              hintStyle: TextStyle(color: Color(0xFF9CA3AF)),
              border: InputBorder.none,
              isDense: true,
              contentPadding: EdgeInsets.zero,
            ),
            style: const TextStyle(
              fontSize: 16,
              color: Colors.black,
            ),
            onChanged: (value) => setState(() {}),
          ),
        ],
      ),
    );
  }

  /// 카테고리 선택 모달
  Future<void> _showCategoryModal() async {
    final categories = [
      '디지털기기',
      '생활가전',
      '가구/인테리어',
      '유아동',
      '생활/가공식품',
      '유아도서',
      '스포츠/레저',
      '여성잡화',
      '여성의류',
      '남성패션/잡화',
      '게임/취미',
      '뷰티/미용',
      '반려동물용품',
      '도서/티켓/음반',
      '식물',
      '기타 중고물품',
    ];

    final selected = await showModalBottomSheet<String>(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              '카테고리 선택',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(categories[index]),
                    onTap: () => Navigator.pop(context, categories[index]),
                    trailing: _selectedCategory == categories[index]
                        ? const Icon(Icons.check, color: KarrotColors.primary)
                        : null,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );

    if (selected != null) {
      setState(() {
        _selectedCategory = selected;
      });
    }
  }

  /// Category Selector
  Widget _buildCategorySelector() {
    return InkWell(
      onTap: _showCategoryModal,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              '카테고리',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            Row(
              children: [
                if (_selectedCategory.isNotEmpty)
                  Text(
                    _selectedCategory,
                    style: const TextStyle(
                      fontSize: 15,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                const SizedBox(width: 8),
                const Icon(
                  Icons.chevron_right,
                  size: 20,
                  color: Color(0xFF9CA3AF),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Price Input
  Widget _buildPriceInput() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '가격',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 12),

          // Free / Donation Buttons
          Row(
            children: [
              _buildPriceTypeButton(
                '판매하기',
                !_isFree,
                () => setState(() => _isFree = false),
              ),
              const SizedBox(width: 8),
              _buildPriceTypeButton(
                '나눔하기',
                _isFree,
                () => setState(() => _isFree = true),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Price Input
          Row(
            children: [
              const Text(
                '₩',
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF9CA3AF),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  controller: _priceController,
                  decoration: const InputDecoration(
                    hintText: '가격을 입력하세요',
                    hintStyle: TextStyle(color: Color(0xFF9CA3AF)),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.black,
                  ),
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  enabled: !_isFree,
                  onChanged: (value) => setState(() {}),
                ),
              ),
              const Icon(
                Icons.chevron_right,
                size: 20,
                color: Color(0xFF9CA3AF),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPriceTypeButton(String label, bool isSelected, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(
            color: isSelected ? KarrotColors.primary : const Color(0xFFD1D5DB),
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            color: isSelected ? KarrotColors.primary : const Color(0xFF6B7280),
          ),
        ),
      ),
    );
  }

  /// Price Suggestion Toggle
  Widget _buildPriceSuggestionToggle() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            '가격 제안 받기',
            style: TextStyle(
              fontSize: 15,
              color: Color(0xFF374151),
            ),
          ),
          _buildToggleSwitch(
            _isPriceSuggestion,
            (value) => setState(() => _isPriceSuggestion = value),
          ),
        ],
      ),
    );
  }

  /// Description Input
  Widget _buildDescriptionInput() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '자세한 설명',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _descriptionController,
            decoration: const InputDecoration(
              hintText: '이웃에게 올릴 게시글 내용을 작성해 주세요. (판매 금지 물품은 게시가 제한될 수 있어요.)\n\n신뢰할 수 있는 거래를 위해 자세히 적어주세요.\n공정거래위원회, 전기통신금융사기 피해방지 및 피해금 환급에 관한 특별법 등 관련 법령을 준수하세요.',
              hintStyle: TextStyle(
                color: Color(0xFF9CA3AF),
                height: 1.5,
              ),
              border: InputBorder.none,
              isDense: true,
              contentPadding: EdgeInsets.zero,
            ),
            style: const TextStyle(
              fontSize: 15,
              color: Colors.black,
              height: 1.5,
            ),
            maxLines: 8,
          ),
        ],
      ),
    );
  }

  /// Additional Options
  Widget _buildAdditionalOptions() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: ElevatedButton(
        onPressed: () {
          // TODO: 상세 옵션 (보증기간, 교환/환불 여부 등)
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF1F2937),
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(6),
          ),
          elevation: 0,
        ),
        child: const Text(
          '상세 보는 물건',
          style: TextStyle(fontSize: 14),
        ),
      ),
    );
  }

  /// Transaction Location
  Widget _buildTransactionLocation() {
    return InkWell(
      onTap: () {
        // TODO: 거래 희망 장소 설정
      },
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '거래 희망',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1F2937),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '거래 희망 장소',
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.white,
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        '위치 추가',
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF9CA3AF),
                        ),
                      ),
                      SizedBox(width: 8),
                      Icon(
                        Icons.chevron_right,
                        size: 20,
                        color: Color(0xFF9CA3AF),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Show in Neighborhood Toggle
  Widget _buildShowInNeighborhoodToggle() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                '이웃에게 같은 글 올리기',
                style: TextStyle(
                  fontSize: 15,
                  color: Color(0xFF374151),
                ),
              ),
              _buildToggleSwitch(
                _showInNeighborhood,
                (value) => setState(() => _showInNeighborhood = value),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF9FAFB),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 20,
                  height: 20,
                  margin: const EdgeInsets.only(top: 2),
                  decoration: const BoxDecoration(
                    color: KarrotColors.primary,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.access_time,
                    size: 12,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    '이웃에게는 동네생활이 필요해요. 지금은 글을 작성중인 중고나라에만 글을 올릴 수 있어요.',
                    style: TextStyle(
                      fontSize: 13,
                      color: Color(0xFF6B7280),
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Toggle Switch
  Widget _buildToggleSwitch(bool value, ValueChanged<bool> onChanged) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: Container(
        width: 44,
        height: 24,
        decoration: BoxDecoration(
          color: value ? KarrotColors.primary : const Color(0xFFE5E7EB),
          borderRadius: BorderRadius.circular(12),
        ),
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 200),
          alignment: value ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            width: 20,
            height: 20,
            margin: const EdgeInsets.symmetric(horizontal: 2),
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
    );
  }

  /// Bottom Submit Button
  Widget _buildBottomButton(bool canSubmit) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: Color(0xFFF1F3F5), width: 1),
        ),
      ),
      padding: const EdgeInsets.all(16),
      child: SafeArea(
        child: ElevatedButton(
          onPressed: canSubmit ? _submitProduct : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: KarrotColors.primary,
            foregroundColor: Colors.white,
            disabledBackgroundColor: const Color(0xFFE5E7EB),
            disabledForegroundColor: const Color(0xFF9CA3AF),
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            elevation: 0,
          ),
          child: const Text(
            '작성 완료',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

}
