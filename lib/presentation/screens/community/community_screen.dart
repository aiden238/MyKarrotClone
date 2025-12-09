import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../config/theme/colors.dart';
import '../../../data/models/community_post_model.dart';
import '../../widgets/common/custom_bottom_navigation_bar.dart';
import '../../providers/community_provider.dart';
import '../home/home_screen_refactored.dart';
import '../nearby/nearby_screen.dart';
import '../chat/chat_list_screen.dart';
import '../profile/my_karrot_screen.dart';
import 'write_post_screen.dart';

class CommunityScreen extends ConsumerStatefulWidget {
  const CommunityScreen({super.key});

  @override
  ConsumerState<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends ConsumerState<CommunityScreen> {
  int _selectedCategoryIndex = 0;
  String _currentLocation = '역삼동';
  
  final List<String> _categories = [
    '전체',
    '우리동네질문',
    '동네맛집',
    '동네사진',
    '분실/실종',
    '사건사고',
  ];

  String? get _selectedCategory {
    if (_selectedCategoryIndex == 0) return null; // 전체
    return _getCategoryForFilter(_categories[_selectedCategoryIndex]);
  }

  String _getCategoryForFilter(String displayCategory) {
    // UI 표시용 카테고리를 DB 저장용으로 변환
    switch (displayCategory) {
      case '우리동네질문':
        return '동네질문';
      default:
        return displayCategory;
    }
  }

  // Mock 데이터는 제거하고 Supabase에서 가져옴
  final List<CommunityPostModel> _mockPosts = [
    CommunityPostModel(
      id: '1',
      category: '동네질문',
      title: '역삼동 맛있는 중식당 추천해주세요',
      content: '이사온지 얼마 안 되어서 동네 맛집을 잘 모르겠어요. 중식당 추천 부탁드립니다!',
      location: '역삼동',
      timeAgo: '10분 전',
      likes: 5,
      comments: 12,
      views: 234,
      hasImage: true,
      authorId: 'user1',
      authorName: '당근유저1',
      createdAt: DateTime.now().subtract(const Duration(minutes: 10)),
      updatedAt: DateTime.now().subtract(const Duration(minutes: 10)),
    ),
    CommunityPostModel(
      id: '2',
      category: '동네맛집',
      title: '역삼역 근처 파스타 맛집 발견!',
      content: '우연히 들어간 이탈리안 레스토랑인데 파스타가 정말 맛있더라구요. 가격도 합리적이에요.',
      location: '역삼동',
      timeAgo: '1시간 전',
      likes: 23,
      comments: 8,
      views: 456,
      hasImage: true,
      authorId: 'user2',
      authorName: '당근유저2',
      createdAt: DateTime.now().subtract(const Duration(hours: 1)),
      updatedAt: DateTime.now().subtract(const Duration(hours: 1)),
    ),
    CommunityPostModel(
      id: '3',
      category: '우리동네질문',
      title: '강남역 헬스장 추천 부탁드려요',
      content: '집 근처에서 다닐만한 헬스장 찾고있는데 혹시 추천해주실 곳 있나요?',
      location: '역삼동',
      timeAgo: '2시간 전',
      likes: 8,
      comments: 15,
      views: 189,
      hasImage: false,
      authorId: 'user3',
      authorName: '당근유저3',
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      updatedAt: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    CommunityPostModel(
      id: '4',
      category: '분실/실종',
      title: '고양이를 찾습니다 🐱',
      content: '러시안블루 3살 여아 이름은 나비입니다. 12월 8일 저녁 7시경 역삼동에서 실종되었습니다.',
      location: '역삼동',
      timeAgo: '3시간 전',
      likes: 45,
      comments: 23,
      views: 892,
      hasImage: true,
      authorId: 'user4',
      authorName: '당근유저4',
      createdAt: DateTime.now().subtract(const Duration(hours: 3)),
      updatedAt: DateTime.now().subtract(const Duration(hours: 3)),
    ),
    CommunityPostModel(
      id: '5',
      category: '동네사진',
      title: '오늘 석양이 너무 예뻐서 찍었어요',
      content: '테헤란로에서 본 석양입니다. 다들 좋은 하루 보내세요!',
      location: '역삼동',
      timeAgo: '5시간 전',
      likes: 67,
      comments: 11,
      views: 1234,
      hasImage: true,
      authorId: 'user5',
      authorName: '당근유저5',
      createdAt: DateTime.now().subtract(const Duration(hours: 5)),
      updatedAt: DateTime.now().subtract(const Duration(hours: 5)),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          '동네생활',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search, color: Colors.black),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_outlined, color: Colors.black),
          ),
        ],
      ),
      body: Column(
        children: [
          // Category chips
          Container(
            height: 48,
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                final isSelected = index == _selectedCategoryIndex;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(_categories[index]),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() => _selectedCategoryIndex = index);
                      // Provider에 카테고리 변경 알림
                      ref.invalidate(communityPostListProvider(_currentLocation, category: _selectedCategory));
                    },
                    backgroundColor: const Color(0xFFF5F5F5),
                    selectedColor: KarrotColors.primary,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : Colors.black,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: BorderSide.none,
                    ),
                  ),
                );
              },
            ),
          ),
          const Divider(height: 1, color: Color(0xFFF0F0F0)),
          // Posts list (Supabase 연동)
          Expanded(
            child: _buildPostsList(),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _navigateToWritePost,
        backgroundColor: KarrotColors.primary,
        child: const Icon(Icons.edit, color: Colors.white),
      ),
      bottomNavigationBar: CustomBottomNavigationBar(
        currentIndex: 1,
        onTap: _onBottomNavTap,
      ),
    );
  }

  Widget _buildPostsList() {
    final postsAsync = ref.watch(communityPostListProvider(_currentLocation, category: _selectedCategory));

    return postsAsync.when(
      data: (posts) {
        if (posts.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.article_outlined, size: 64, color: Colors.grey),
                const SizedBox(height: 16),
                Text(
                  _selectedCategoryIndex == 0
                      ? '아직 게시글이 없어요\n첫 게시글을 작성해보세요!'
                      : '${_categories[_selectedCategoryIndex]} 게시글이 없어요',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(communityPostListProvider(_currentLocation, category: _selectedCategory));
          },
          child: ListView.separated(
            itemCount: posts.length,
            separatorBuilder: (context, index) => const Divider(
              height: 1,
              color: Color(0xFFF0F0F0),
            ),
            itemBuilder: (context, index) {
              final post = posts[index];
              return _CommunityPostItem(post: post);
            },
          ),
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.grey),
            const SizedBox(height: 16),
            Text('오류가 발생했습니다\n$error', textAlign: TextAlign.center),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                ref.invalidate(communityPostListProvider(_currentLocation, category: _selectedCategory));
              },
              child: const Text('다시 시도'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _navigateToWritePost() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const WritePostScreen(),
      ),
    );

    if (result != null && result is CommunityPostModel && mounted) {
      try {
        await ref.read(communityPostListProvider(_currentLocation, category: _selectedCategory).notifier).addPost(result);
        if (mounted) {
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
      }
    }
  }

  void _onBottomNavTap(int index) {
    if (index == 1) return; // Already on community
    
    Widget screen;
    switch (index) {
      case 0:
        screen = const HomeScreen();
        break;
      case 2:
        screen = const NearbyScreen();
        break;
      case 3:
        screen = const ChatListScreen();
        break;
      case 4:
        screen = const MyKarrotScreen();
        break;
      default:
        return;
    }
    
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => screen),
    );
  }
}

class _CommunityPostItem extends StatelessWidget {
  final CommunityPostModel post;

  const _CommunityPostItem({required this.post});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Category
                  Text(
                    post.category,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF666666),
                    ),
                  ),
                  const SizedBox(height: 4),
                  // Title
                  Text(
                    post.title,
                    style: const TextStyle(
                      fontSize: 15,
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  // Content
                  Text(
                    post.content,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF666666),
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  // Meta info
                  Row(
                    children: [
                      Text(
                        '${post.location} · ${post.timeAgo}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF999999),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  // Engagement
                  Row(
                    children: [
                      const Icon(
                        Icons.favorite_border,
                        size: 16,
                        color: Color(0xFF999999),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${post.likes}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF999999),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Icon(
                        Icons.chat_bubble_outline,
                        size: 16,
                        color: Color(0xFF999999),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${post.comments}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF999999),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Icon(
                        Icons.remove_red_eye_outlined,
                        size: 16,
                        color: Color(0xFF999999),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${post.views}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF999999),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            if (post.hasImage) ...[
              const SizedBox(width: 12),
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F5F5),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.image, color: Color(0xFFCCCCCC)),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// CommunityPost 클래스는 CommunityPostModel로 대체됨
