import 'package:flutter/material.dart';
import '../../../config/theme/colors.dart';
import '../../widgets/common/custom_bottom_navigation_bar.dart';
import '../home/home_screen_refactored.dart';
import '../community/community_screen.dart';
import '../chat/chat_list_screen.dart';
import '../profile/my_karrot_screen.dart';

class NearbyScreen extends StatefulWidget {
  const NearbyScreen({super.key});

  @override
  State<NearbyScreen> createState() => _NearbyScreenState();
}

class _NearbyScreenState extends State<NearbyScreen> {
  final List<NearbyCategory> _categories = [
    NearbyCategory(icon: Icons.restaurant, label: '맛집'),
    NearbyCategory(icon: Icons.local_cafe, label: '카페'),
    NearbyCategory(icon: Icons.local_hospital, label: '병원'),
    NearbyCategory(icon: Icons.local_pharmacy, label: '약국'),
    NearbyCategory(icon: Icons.fitness_center, label: '운동'),
    NearbyCategory(icon: Icons.school, label: '학원'),
    NearbyCategory(icon: Icons.pets, label: '반려동물'),
    NearbyCategory(icon: Icons.build, label: '생활편의'),
  ];

  final List<NearbyPlace> _places = [
    NearbyPlace(
      name: '역삼 커피 로스터스',
      category: '카페',
      rating: 4.8,
      reviewCount: 127,
      distance: '0.3km',
      hasImage: true,
    ),
    NearbyPlace(
      name: '강남 동물병원',
      category: '병원',
      rating: 4.5,
      reviewCount: 89,
      distance: '0.5km',
      hasImage: true,
    ),
    NearbyPlace(
      name: '테헤란 피트니스',
      category: '운동',
      rating: 4.2,
      reviewCount: 234,
      distance: '0.8km',
      hasImage: true,
    ),
    NearbyPlace(
      name: '역삼 떡볶이',
      category: '맛집',
      rating: 4.9,
      reviewCount: 456,
      distance: '1.2km',
      hasImage: true,
    ),
    NearbyPlace(
      name: '선릉 약국',
      category: '약국',
      rating: 4.6,
      reviewCount: 67,
      distance: '1.5km',
      hasImage: true,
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
          '내 근처',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_outlined, color: Colors.black),
          ),
        ],
      ),
      body: Column(
        children: [
          // Map area
          Container(
            height: MediaQuery.of(context).size.height * 0.35,
            color: const Color(0xFFE8F5E9),
            child: Stack(
              children: [
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.map_outlined,
                        size: 64,
                        color: Colors.green.shade300,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '지도 영역 (Google Maps 연동 필요)',
                        style: TextStyle(
                          color: Colors.green.shade700,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  bottom: 16,
                  right: 16,
                  child: FloatingActionButton(
                    mini: true,
                    backgroundColor: Colors.white,
                    onPressed: () {},
                    child: const Icon(
                      Icons.my_location,
                      color: KarrotColors.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Categories
          Container(
            height: 100,
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                final category = _categories[index];
                return Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: Column(
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFF3E0),
                          borderRadius: BorderRadius.circular(28),
                        ),
                        child: Icon(
                          category.icon,
                          color: KarrotColors.primary,
                          size: 28,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        category.label,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          const Divider(height: 1, color: Color(0xFFF0F0F0), thickness: 8),
          // Places list
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: _places.length,
              separatorBuilder: (context, index) => const Divider(
                height: 24,
                color: Color(0xFFF0F0F0),
              ),
              itemBuilder: (context, index) {
                final place = _places[index];
                return _NearbyPlaceItem(place: place);
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: CustomBottomNavigationBar(
        currentIndex: 2,
        onTap: _onBottomNavTap,
      ),
    );
  }

  void _onBottomNavTap(int index) {
    if (index == 2) return; // Already on nearby
    
    Widget screen;
    switch (index) {
      case 0:
        screen = const HomeScreen();
        break;
      case 1:
        screen = const CommunityScreen();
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

class _NearbyPlaceItem extends StatelessWidget {
  final NearbyPlace place;

  const _NearbyPlaceItem({required this.place});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Row(
        children: [
          // Image
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: const Color(0xFFF5F5F5),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.store, color: Color(0xFFCCCCCC), size: 32),
          ),
          const SizedBox(width: 12),
          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  place.name,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  place.category,
                  style: const TextStyle(
                    fontSize: 12,
                    color: KarrotColors.primary,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(
                      Icons.star,
                      size: 14,
                      color: Color(0xFFFFB800),
                    ),
                    const SizedBox(width: 2),
                    Text(
                      '${place.rating}',
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF666666),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '(${place.reviewCount})',
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF999999),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      place.distance,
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
        ],
      ),
    );
  }
}

class NearbyCategory {
  final IconData icon;
  final String label;

  NearbyCategory({required this.icon, required this.label});
}

class NearbyPlace {
  final String name;
  final String category;
  final double rating;
  final int reviewCount;
  final String distance;
  final bool hasImage;

  NearbyPlace({
    required this.name,
    required this.category,
    required this.rating,
    required this.reviewCount,
    required this.distance,
    required this.hasImage,
  });
}
