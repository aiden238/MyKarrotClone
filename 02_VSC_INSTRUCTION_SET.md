# 🚀 VSCode Instruction Set: Flutter + Supabase Project

> **목적:** VSCode에서 Flutter 당근마켓 클론 개발 시 반드시 따라야 할 지침
> **대상:** 개발자 및 AI Assistant
> **Stack:** Flutter + Supabase (Auth, DB, Storage, Realtime)
> **Updated:** 2025-12-09

---

## 🎯 핵심 원칙 (Core Principles)

### [Rule 1] Supabase First 🔐
**우리는 로컬 목업이 아닌 "실제 Supabase Backend"를 사용한다.**

```
✅ DO:
- supabase_flutter 패키지 사용
- 실제 API 호출 (Mock X)
- RLS 정책 고려

❌ DON'T:
- 로컬 목업 데이터
- 하드코딩된 테스트 데이터
- Mock 라이브러리 사용
```

**필수 구현사항:**
- Null Safety: 모든 변수에 `?` 또는 초기값 명시
- 비동기 처리: `async/await` 철저히 관리
- 에러 처리: try-catch로 모든 Supabase 호출 감싸기

**예시:**
```dart
// ✅ GOOD
Future<void> fetchProducts() async {
  try {
    final response = await supabase
        .from('products')
        .select()
        .eq('status', 'available');
    // 처리
  } catch (e) {
    print('Error: $e');
  }
}

// ❌ BAD
void fetchProducts() {
  // 로컬 더미 데이터만 사용
  final products = [/* 더미 데이터 */];
}
```

---

### [Rule 2] UI/UX Priorities 🎨

#### ✨ 2.1 Hero Animation (필수)
**리스트에서 상세 페이지로 이미지 전환할 때 Hero Animation 적용**

```dart
// HomePage (리스트)
Hero(
  tag: 'product-${product.id}',
  child: Image.network(product.images[0]),
)

// DetailPage
Hero(
  tag: 'product-${product.id}',
  child: Image.network(product.images[0]),
)
```

**시각적 효과:**
- 부드러운 이미지 전환 애니메이션
- 사용자 경험 향상
- 앱 프리미엄감 증대

#### ⏳ 2.2 Loading State (필수)
**데이터 로딩 중일 때 UI 상태 명확하게 표시**

```dart
// 방법 1: CircularProgressIndicator
FutureBuilder(
  future: fetchProducts(),
  builder: (context, snapshot) {
    if (snapshot.connectionState == ConnectionState.waiting) {
      return const Center(child: CircularProgressIndicator());
    }
    // ...
  },
)

// 방법 2: Skeleton UI (권장)
if (isLoading) {
  return ListView.builder(
    itemCount: 10,
    itemBuilder: (context, index) => SkeletonProductCard(),
  );
}
```

#### 🎬 2.3 Smooth Transitions
- 화면 전환: `PageTransition` 또는 `CupertinoPageRoute`
- 버튼 액션: `ElevatedButton` + `onPressed`
- 스크롤: `SmootScroll` 또는 자연스러운 가속도

---

## 📂 Project Structure

### 디렉터리 레이아웃 (최종)

```
lib/
├── main.dart                              # 진입점 (Supabase 초기화)
│
├── config/
│   ├── supabase_config.dart              # Supabase 설정
│   └── app_constants.dart                # 상수값
│
├── models/                                # 📦 Data Models (Freezed)
│   ├── product_model.dart
│   ├── user_model.dart
│   ├── chat_room_model.dart
│   └── message_model.dart
│
├── repositories/                          # 🏗️ Data Access Layer
│   ├── product_repository.dart
│   ├── user_repository.dart
│   ├── chat_repository.dart
│   └── auth_repository.dart
│
├── providers/                             # 🔧 State Management (Riverpod)
│   ├── auth_provider.dart
│   ├── product_provider.dart
│   ├── user_provider.dart
│   └── chat_provider.dart
│
├── screens/                               # 📱 Pages/Screens
│   ├── splash_screen.dart                # 스플래시 (Auth 체크)
│   ├── auth/
│   │   ├── login_screen.dart
│   │   └── signup_screen.dart
│   ├── home/
│   │   ├── home_screen.dart              # 메인 탭
│   │   ├── home_tab.dart                 # 홈 탭 (상품 리스트)
│   │   ├── community_tab.dart            # 동네생활 탭
│   │   ├── nearby_tab.dart               # 내 근처 탭
│   │   ├── chat_tab.dart                 # 채팅 탭
│   │   └── profile_tab.dart              # 나의 당근 탭
│   ├── product/
│   │   ├── product_detail_screen.dart    # 상품 상세
│   │   └── write_product_screen.dart     # 상품 등록
│   └── chat/
│       └── chat_room_screen.dart         # 채팅방
│
├── widgets/                               # 🎨 Reusable Widgets
│   ├── product_item.dart                 # 상품 카드
│   ├── product_grid.dart
│   ├── message_bubble.dart
│   └── loading_skeleton.dart
│
└── utils/                                 # 🔨 Utilities
    ├── formatters.dart                   # 날짜, 가격 포맷
    ├── validators.dart
    └── extensions.dart
```

---

## 🗂️ Database Schema (Quick Reference)

### 테이블 구조

```sql
-- users
id (UUID) | email | phone | display_name | profile_image | rating | created_at

-- products
id (UUID) | seller_id | title | description | price | images (JSONB) 
| category | status | views | likes | created_at

-- chat_rooms
id (UUID) | product_id | buyer_id | seller_id | last_message | created_at

-- messages
id (UUID) | room_id | sender_id | content | image_url | is_read | created_at

-- likes
id (UUID) | user_id | product_id | created_at
```

---

## 📅 Development Roadmap (Phase-by-Phase)

### 🔧 Phase 1: 환경 설정 (Setup) - Week 1

**목표:** 프로젝트 기초 구성 및 Supabase 연동

**체크리스트:**
```
□ 필수 패키지 추가
  flutter pub add supabase_flutter riverpod flutter_riverpod freezed_annotation \
    json_serializable dio image_picker intl logger go_router cached_network_image

□ pubspec.yaml 의존성 확인
  - supabase_flutter: ^1.x.x
  - flutter_riverpod: ^2.x.x
  - freezed_annotation: ^2.x.x

□ Supabase 초기화 코드 작성
  - lib/config/supabase_config.dart
  - lib/main.dart에서 Supabase.initialize() 호출

□ SplashScreen 구현
  - Auth State Change 리스닝
  - 로그인 여부에 따라 화면 분기

□ main.dart 최종 구성
```

**구현 코드:**

**`lib/config/supabase_config.dart`**
```dart
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> initSupabase() async {
  await Supabase.initialize(
    url: 'https://your-project.supabase.co',
    anonKey: 'your-anon-key',
  );
}

final supabase = Supabase.instance.client;
```

**`lib/main.dart`**
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_karrot_clone/config/supabase_config.dart';
import 'package:my_karrot_clone/screens/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initSupabase();
  runApp(const ProviderScope(child: MyKarrotApp()));
}

class MyKarrotApp extends ConsumerWidget {
  const MyKarrotApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      title: '당근마켓',
      theme: ThemeData(primarySwatch: Colors.orange),
      home: const SplashScreen(),
    );
  }
}
```

**`lib/screens/splash_screen.dart`**
```dart
import 'package:flutter/material.dart';
import 'package:my_karrot_clone/config/supabase_config.dart';
import 'package:my_karrot_clone/screens/auth/login_screen.dart';
import 'package:my_karrot_clone/screens/home/home_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _checkAuth(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final isAuthenticated = snapshot.data ?? false;
        return isAuthenticated ? const HomeScreen() : const LoginScreen();
      },
    );
  }

  Future<bool> _checkAuth() async {
    final user = supabase.auth.currentUser;
    return user != null;
  }
}
```

---

### 👤 Phase 2: 인증 및 베이스 (Auth) - Week 2

**목표:** 사용자 인증 시스템 구현 및 메인 화면 레이아웃

**체크리스트:**
```
□ LoginScreen 구현
  - 카카오 로그인 또는 휴대폰 인증 UI
  - Supabase Auth 연동

□ AuthRepository 작성
  - signInWithKakao() 메서드
  - signInWithOTP() / verifyOTP() 메서드
  - signOut() 메서드

□ MainScreen (Home Screen) 구현
  - BottomNavigationBar (5개 탭)
  - 탭 1: 홈 (상품 리스트)
  - 탭 2: 동네생활
  - 탭 3: 내 근처
  - 탭 4: 채팅
  - 탭 5: 나의 당근

□ 상태관리 (Riverpod) 구성
  - auth_provider.dart
  - user_provider.dart
```

**구현 코드:**

**`lib/repositories/auth_repository.dart`**
```dart
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:my_karrot_clone/config/supabase_config.dart';

class AuthRepository {
  Future<User?> signInWithKakao() async {
    try {
      final response = await supabase.auth.signInWithOAuth(
        OAuthProvider.kakao,
        redirectTo: 'com.example.mykarrotclone://auth-callback',
      );
      return response.user;
    } catch (e) {
      throw Exception('카카오 로그인 실패: $e');
    }
  }

  Future<void> signOut() async {
    await supabase.auth.signOut();
  }

  User? getCurrentUser() => supabase.auth.currentUser;
}
```

**`lib/providers/auth_provider.dart`**
```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:my_karrot_clone/repositories/auth_repository.dart';
import 'package:my_karrot_clone/config/supabase_config.dart';

final authRepositoryProvider = Provider((ref) => AuthRepository());

final currentUserProvider = StreamProvider<User?>((ref) {
  return supabase.auth.onAuthStateChange.map((data) => data.session?.user);
});

final authStateProvider = StreamProvider<AuthState>((ref) {
  return supabase.auth.onAuthStateChange.map((data) {
    if (data.session?.user != null) {
      return AuthState.authenticated;
    }
    return AuthState.unauthenticated;
  });
});

enum AuthState { authenticated, unauthenticated }
```

**`lib/screens/home/home_screen.dart`**
```dart
import 'package:flutter/material.dart';
import 'package:my_karrot_clone/screens/home/home_tab.dart';
import 'package:my_karrot_clone/screens/home/community_tab.dart';
import 'package:my_karrot_clone/screens/home/nearby_tab.dart';
import 'package:my_karrot_clone/screens/home/chat_tab.dart';
import 'package:my_karrot_clone/screens/home/profile_tab.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _tabs = [
    const HomeTab(),
    const CommunityTab(),
    const NearbyTab(),
    const ChatTab(),
    const ProfileTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _tabs[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: '홈',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_bubble_outline),
            label: '동네생활',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.location_on_outlined),
            label: '내 근처',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.message_outlined),
            label: '채팅',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: '나의 당근',
          ),
        ],
      ),
    );
  }
}
```

---

### 📝 Phase 3: 상품 읽기/쓰기 (Core Feature) - Week 3-4

**목표:** 상품 등록 및 상품 목록 조회 기능 완성

#### 📤 Phase 3.1: Write (상품 등록)

**체크리스트:**
```
□ WriteProductScreen 구현
  - 제목, 가격, 설명, 카테고리 입력
  - 이미지 피커 연결 (image_picker)
  
□ 이미지 업로드 로직
  - Supabase Storage에 이미지 업로드
  - public_url 반환
  
□ 상품 등록 (Insert)
  - products 테이블에 데이터 저장
  - images: JSONB 형식으로 저장
  
□ 에러 처리
  - 이미지 선택 안 했을 때
  - 필수 입력 필드 미작성
  - Supabase 업로드 실패
```

**구현 코드:**

**`lib/repositories/product_repository.dart`**
```dart
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:my_karrot_clone/config/supabase_config.dart';
import 'package:my_karrot_clone/models/product_model.dart';

class ProductRepository {
  Future<List<ProductModel>> getProducts() async {
    try {
      final response = await supabase
          .from('products')
          .select()
          .eq('status', 'available')
          .order('created_at', ascending: false);

      return (response as List)
          .map((e) => ProductModel.fromJson(e))
          .toList();
    } catch (e) {
      throw Exception('상품 조회 실패: $e');
    }
  }

  Future<ProductModel> createProduct(ProductModel product) async {
    try {
      final response = await supabase
          .from('products')
          .insert(product.toJson())
          .select()
          .single();

      return ProductModel.fromJson(response);
    } catch (e) {
      throw Exception('상품 등록 실패: $e');
    }
  }
}
```

**`lib/repositories/storage_repository.dart`**
```dart
import 'dart:io';
import 'package:my_karrot_clone/config/supabase_config.dart';

class StorageRepository {
  Future<String> uploadProductImage(File file) async {
    try {
      final fileName = '${DateTime.now().millisecondsSinceEpoch}_product.jpg';
      final path = 'products/$fileName';

      await supabase.storage.from('karrot-bucket').upload(path, file);

      final publicUrl = supabase.storage
          .from('karrot-bucket')
          .getPublicUrl(path);

      return publicUrl;
    } catch (e) {
      throw Exception('이미지 업로드 실패: $e');
    }
  }
}
```

**`lib/screens/product/write_product_screen.dart`**
```dart
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:my_karrot_clone/repositories/storage_repository.dart';
import 'package:my_karrot_clone/repositories/product_repository.dart';
import 'package:my_karrot_clone/models/product_model.dart';

class WriteProductScreen extends StatefulWidget {
  const WriteProductScreen({Key? key}) : super(key: key);

  @override
  State<WriteProductScreen> createState() => _WriteProductScreenState();
}

class _WriteProductScreenState extends State<WriteProductScreen> {
  final _titleController = TextEditingController();
  final _priceController = TextEditingController();
  final _descriptionController = TextEditingController();
  final ImagePicker _picker = ImagePicker();
  List<File> _images = [];
  bool _isLoading = false;

  Future<void> _pickImages() async {
    final pickedFiles = await _picker.pickMultiImage();
    setState(() {
      _images = pickedFiles.map((e) => File(e.path)).toList();
    });
  }

  Future<void> _uploadProduct() async {
    if (_titleController.text.isEmpty || _priceController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('제목과 가격을 입력해주세요')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      // 이미지 업로드
      final storageRepo = StorageRepository();
      final imageUrls = <String>[];
      for (final image in _images) {
        final url = await storageRepo.uploadProductImage(image);
        imageUrls.add(url);
      }

      // 상품 생성
      final product = ProductModel(
        id: '',
        sellerId: '',
        title: _titleController.text,
        price: int.parse(_priceController.text),
        description: _descriptionController.text,
        images: imageUrls,
        category: '기타',
        status: 'available',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      final productRepo = ProductRepository();
      await productRepo.createProduct(product);

      if (!mounted) return;
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('상품이 등록되었습니다')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('오류: $e')),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('상품 등록')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: '제목',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _priceController,
              decoration: const InputDecoration(
                labelText: '가격',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _descriptionController,
              decoration: const InputDecoration(
                labelText: '설명',
                border: OutlineInputBorder(),
              ),
              maxLines: 5,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _pickImages,
              child: const Text('이미지 선택'),
            ),
            if (_images.isNotEmpty)
              GridView.builder(
                shrinkWrap: true,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                ),
                itemCount: _images.length,
                itemBuilder: (context, index) => Image.file(_images[index]),
              ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _isLoading ? null : _uploadProduct,
              child: _isLoading
                  ? const CircularProgressIndicator()
                  : const Text('등록하기'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _priceController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }
}
```

#### 📖 Phase 3.2: Read (상품 목록)

**체크리스트:**
```
□ HomeTab 구현
  - FutureBuilder로 상품 조회
  - ProductItem 위젯으로 리스트 표시
  - Hero Animation 적용
  
□ 로딩 상태 처리
  - 데이터 로딩 중 Skeleton UI 또는 로딩 인디케이터
  
□ 에러 처리
  - 조회 실패 시 에러 메시지 표시
```

**구현 코드:**

**`lib/models/product_model.dart`**
```dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_model.freezed.dart';
part 'product_model.g.dart';

@freezed
class ProductModel with _$ProductModel {
  const factory ProductModel({
    required String id,
    required String sellerId,
    required String title,
    required int price,
    String? description,
    List<String>? images,
    String? category,
    @Default('available') String status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ProductModel;

  factory ProductModel.fromJson(Map<String, dynamic> json) =>
      _$ProductModelFromJson(json);
}
```

**`lib/providers/product_provider.dart`**
```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_karrot_clone/repositories/product_repository.dart';
import 'package:my_karrot_clone/models/product_model.dart';

final productRepositoryProvider = Provider((ref) => ProductRepository());

final productsProvider = FutureProvider<List<ProductModel>>((ref) async {
  final repository = ref.watch(productRepositoryProvider);
  return repository.getProducts();
});
```

**`lib/screens/home/home_tab.dart`**
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_karrot_clone/providers/product_provider.dart';
import 'package:my_karrot_clone/widgets/product_item.dart';

class HomeTab extends ConsumerWidget {
  const HomeTab({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productsAsync = ref.watch(productsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('당근마켓')),
      body: productsAsync.when(
        data: (products) => GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.75,
          ),
          itemCount: products.length,
          itemBuilder: (context, index) => ProductItem(
            product: products[index],
          ),
        ),
        loading: () => const Center(
          child: CircularProgressIndicator(),
        ),
        error: (err, stack) => Center(
          child: Text('오류: $err'),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const WriteProductScreen(),
          ),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }
}
```

**`lib/widgets/product_item.dart`**
```dart
import 'package:flutter/material.dart';
import 'package:my_karrot_clone/models/product_model.dart';
import 'package:my_karrot_clone/screens/product/product_detail_screen.dart';

class ProductItem extends StatelessWidget {
  final ProductModel product;

  const ProductItem({Key? key, required this.product}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ProductDetailScreen(product: product),
        ),
      ),
      child: Card(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Animation
            Hero(
              tag: 'product-${product.id}',
              child: Container(
                width: double.infinity,
                height: 150,
                color: Colors.grey[300],
                child: product.images?.isNotEmpty ?? false
                    ? Image.network(
                        product.images!.first,
                        fit: BoxFit.cover,
                      )
                    : const Icon(Icons.image),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '${product.price}원',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.orange,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
```

---

### 🗣️ Phase 4: 상세 및 채팅 (Advanced) - Week 5-6

**목표:** 상품 상세 페이지 및 실시간 채팅 기능 완성

#### 📄 Phase 4.1: Detail Page

**체크리스트:**
```
□ ProductDetailScreen 구현
  - SliverAppBar with Hero Animation
  - 상품 상세 정보 표시
  - 판매자 프로필 정보
  - 하단 액션 바 ("채팅하기", "찜하기")
  
□ 상품 이미지 갤러리
  - PageView로 이미지 스와이프
  - 인디케이터 (현재 페이지 / 총 페이지)
```

**구현 코드:**

**`lib/screens/product/product_detail_screen.dart`**
```dart
import 'package:flutter/material.dart';
import 'package:my_karrot_clone/models/product_model.dart';
import 'package:my_karrot_clone/screens/chat/chat_room_screen.dart';

class ProductDetailScreen extends StatefulWidget {
  final ProductModel product;

  const ProductDetailScreen({Key? key, required this.product})
      : super(key: key);

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  late PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  Widget build(BuildContext context) {
    final images = widget.product.images ?? [];

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // 이미지 갤러리 with Hero
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: 'product-${widget.product.id}',
                child: images.isNotEmpty
                    ? PageView.builder(
                        controller: _pageController,
                        onPageChanged: (page) =>
                            setState(() => _currentPage = page),
                        itemCount: images.length,
                        itemBuilder: (context, index) =>
                            Image.network(images[index], fit: BoxFit.cover),
                      )
                    : const Icon(Icons.image, size: 100),
              ),
            ),
          ),
          // 상품 정보
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 이미지 인디케이터
                  if (images.isNotEmpty)
                    Center(
                      child: Text(
                        '${_currentPage + 1} / ${images.length}',
                        style: const TextStyle(fontSize: 12),
                      ),
                    ),
                  const SizedBox(height: 16),
                  // 제목
                  Text(
                    widget.product.title,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  // 가격
                  Text(
                    '${widget.product.price}원',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.orange,
                    ),
                  ),
                  const SizedBox(height: 16),
                  // 설명
                  if (widget.product.description != null)
                    Text(widget.product.description!),
                  const SizedBox(height: 24),
                  // 판매자 정보 (미리보기)
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey[300]!),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        const CircleAvatar(radius: 30),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('판매자이름'),
                            Text(
                              '매너온도 ${37.5}°C',
                              style: const TextStyle(fontSize: 12),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      // 하단 액션바
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: Colors.grey[300]!)),
        ),
        child: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.favorite_border),
              onPressed: () {
                // 찜하기 로직
              },
            ),
            const SizedBox(width: 8),
            Expanded(
              child: ElevatedButton(
                onPressed: () => _startChat(context),
                child: const Text('채팅하기'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _startChat(BuildContext context) {
    // 채팅방 이동 로직
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ChatRoomScreen(product: widget.product),
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}
```

#### 💬 Phase 4.2: Chat Logic

**체크리스트:**
```
□ ChatRepository 구현
  - getChatRoom() 또는 createChatRoom()
  - messages 테이블 Stream
  
□ StreamBuilder로 Realtime 채팅 구현
  - 메시지 목록 리얼타임 업데이트
  - 메시지 버블 (sender/receiver 다르게 표시)
  
□ 메시지 입력 및 전송
  - 메시지 입력 필드
  - 전송 버튼 -> DB Insert
```

**구현 코드:**

**`lib/repositories/chat_repository.dart`**
```dart
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:my_karrot_clone/config/supabase_config.dart';
import 'package:my_karrot_clone/models/chat_room_model.dart';

class ChatRepository {
  // 채팅방 조회 또는 생성
  Future<String> getOrCreateChatRoom({
    required String productId,
    required String buyerId,
    required String sellerId,
  }) async {
    try {
      // 기존 채팅방 확인
      final existing = await supabase
          .from('chat_rooms')
          .select()
          .eq('product_id', productId)
          .eq('buyer_id', buyerId)
          .eq('seller_id', sellerId);

      if (existing.isNotEmpty) {
        return existing[0]['id'];
      }

      // 새로운 채팅방 생성
      final response = await supabase
          .from('chat_rooms')
          .insert({
            'product_id': productId,
            'buyer_id': buyerId,
            'seller_id': sellerId,
            'created_at': DateTime.now().toIso8601String(),
          })
          .select()
          .single();

      return response['id'];
    } catch (e) {
      throw Exception('채팅방 생성 실패: $e');
    }
  }

  // 메시지 전송
  Future<void> sendMessage({
    required String roomId,
    required String senderId,
    required String content,
  }) async {
    try {
      await supabase.from('messages').insert({
        'room_id': roomId,
        'sender_id': senderId,
        'content': content,
        'created_at': DateTime.now().toIso8601String(),
      });
    } catch (e) {
      throw Exception('메시지 전송 실패: $e');
    }
  }

  // 메시지 스트림 (실시간)
  Stream<List<Map<String, dynamic>>> getMessagesStream(String roomId) {
    return supabase
        .from('messages')
        .stream(primaryKey: ['id'])
        .eq('room_id', roomId)
        .order('created_at')
        .map((data) => data as List<Map<String, dynamic>>);
  }
}
```

**`lib/screens/chat/chat_room_screen.dart`**
```dart
import 'package:flutter/material.dart';
import 'package:my_karrot_clone/config/supabase_config.dart';
import 'package:my_karrot_clone/models/product_model.dart';
import 'package:my_karrot_clone/repositories/chat_repository.dart';
import 'package:my_karrot_clone/widgets/message_bubble.dart';

class ChatRoomScreen extends StatefulWidget {
  final ProductModel product;

  const ChatRoomScreen({Key? key, required this.product}) : super(key: key);

  @override
  State<ChatRoomScreen> createState() => _ChatRoomScreenState();
}

class _ChatRoomScreenState extends State<ChatRoomScreen> {
  final _messageController = TextEditingController();
  final _chatRepository = ChatRepository();
  late Future<String> _roomIdFuture;
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();

    // 채팅방 ID 조회 또는 생성
    _roomIdFuture = _chatRepository.getOrCreateChatRoom(
      productId: widget.product.id,
      buyerId: supabase.auth.currentUser!.id,
      sellerId: widget.product.sellerId,
    );
  }

  void _sendMessage(String roomId) async {
    if (_messageController.text.isEmpty) return;

    try {
      await _chatRepository.sendMessage(
        roomId: roomId,
        senderId: supabase.auth.currentUser!.id,
        content: _messageController.text,
      );
      _messageController.clear();
      _scrollToBottom();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('오류: $e')),
      );
    }
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String>(
      future: _roomIdFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (!snapshot.hasData) {
          return const Scaffold(
            body: Center(child: Text('오류: 채팅방을 불러올 수 없습니다')),
          );
        }

        final roomId = snapshot.data!;

        return Scaffold(
          appBar: AppBar(
            title: Text(widget.product.title),
            centerTitle: true,
          ),
          body: Column(
            children: [
              // 메시지 목록 (StreamBuilder)
              Expanded(
                child: StreamBuilder<List<Map<String, dynamic>>>(
                  stream: _chatRepository.getMessagesStream(roomId),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    }

                    final messages = snapshot.data ?? [];

                    if (messages.isEmpty) {
                      return const Center(
                        child: Text('메시지가 없습니다'),
                      );
                    }

                    return ListView.builder(
                      controller: _scrollController,
                      itemCount: messages.length,
                      itemBuilder: (context, index) {
                        final message = messages[index];
                        final isMe = message['sender_id'] ==
                            supabase.auth.currentUser!.id;

                        return MessageBubble(
                          message: message['content'],
                          isMe: isMe,
                          time: DateTime.parse(message['created_at']),
                        );
                      },
                    );
                  },
                ),
              ),
              // 메시지 입력
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(color: Colors.grey[300]!),
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _messageController,
                        decoration: const InputDecoration(
                          hintText: '메시지 입력...',
                          border: OutlineInputBorder(),
                          contentPadding: EdgeInsets.all(8),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      icon: const Icon(Icons.send),
                      onPressed: () => _sendMessage(roomId),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }
}
```

**`lib/widgets/message_bubble.dart`**
```dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class MessageBubble extends StatelessWidget {
  final String message;
  final bool isMe;
  final DateTime time;

  const MessageBubble({
    Key? key,
    required this.message,
    required this.isMe,
    required this.time,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        decoration: BoxDecoration(
          color: isMe ? Colors.orange[100] : Colors.grey[200],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(message),
            const SizedBox(height: 4),
            Text(
              DateFormat('HH:mm').format(time),
              style: const TextStyle(fontSize: 10),
            ),
          ],
        ),
      ),
    );
  }
}
```

---

### 🎯 Phase 5: 마무리 (Polish & Connect) - Week 7

**목표:** 모든 탭 연결 및 최종 테스트

**체크리스트:**
```
□ 하단 탭 연결
  - [탭 1] 홈 (HomeTab) ✅
  - [탭 2] 동네생활 (CommunityTab) - 스켈레톤 UI
  - [탭 3] 내 근처 (NearbyTab) - 지도 기능
  - [탭 4] 채팅 (ChatTab) - 채팅 목록
  - [탭 5] 나의 당근 (ProfileTab) - 프로필

□ ProfileTab 구현
  - 사용자 닉네임 표시
  - 매너온도 표시
  - 내가 판매하는 상품 목록
  - 로그아웃 버튼

□ 테스트
  - 전체 플로우 테스트
  - 에러 처리 확인
  - UI/UX 다듬기

□ 배포 준비
  - iOS/Android 빌드
  - 필수 권한 설정 (카메라, 위치 등)
```

**구현 코드:**

**`lib/screens/home/chat_tab.dart`**
```dart
import 'package:flutter/material.dart';
import 'package:my_karrot_clone/config/supabase_config.dart';
import 'package:my_karrot_clone/screens/chat/chat_room_screen.dart';

class ChatTab extends StatelessWidget {
  const ChatTab({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('채팅')),
      body: StreamBuilder(
        stream: supabase
            .from('chat_rooms')
            .stream(primaryKey: ['id'])
            .order('created_at', ascending: false),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final chatRooms = snapshot.data ?? [];

          if (chatRooms.isEmpty) {
            return const Center(child: Text('채팅이 없습니다'));
          }

          return ListView.builder(
            itemCount: chatRooms.length,
            itemBuilder: (context, index) {
              final room = chatRooms[index];
              return ListTile(
                title: Text(room['product_id'] ?? '상품명'),
                subtitle: Text(room['last_message'] ?? '메시지 없음'),
                onTap: () {
                  // 채팅방 이동
                },
              );
            },
          );
        },
      ),
    );
  }
}
```

**`lib/screens/home/profile_tab.dart`**
```dart
import 'package:flutter/material.dart';
import 'package:my_karrot_clone/config/supabase_config.dart';
import 'package:my_karrot_clone/screens/auth/login_screen.dart';

class ProfileTab extends ConsumerWidget {
  const ProfileTab({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentUser = supabase.auth.currentUser;

    return Scaffold(
      appBar: AppBar(title: const Text('나의 당근')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 프로필 정보
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey[300]!),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const CircleAvatar(radius: 40),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        currentUser?.email ?? '사용자',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text('매너온도 37.5°C'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // 메뉴
            const Text(
              '내 활동',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
            ListTile(
              title: const Text('판매 상품'),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () {},
            ),
            ListTile(
              title: const Text('구매 내역'),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () {},
            ),
            ListTile(
              title: const Text('찜한 상품'),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () {},
            ),
            const Divider(),
            // 로그아웃
            ListTile(
              title: const Text('로그아웃'),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () async {
                await supabase.auth.signOut();
                if (context.mounted) {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(
                      builder: (context) => const LoginScreen(),
                    ),
                    (route) => false,
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
```

---

## 🛠️ 필수 구현 체크리스트 (Final Checklist)

### 파일 생성 목록

```
lib/
├── main.dart ✅
├── config/
│   ├── supabase_config.dart ✅
│   └── app_constants.dart
├── models/
│   ├── product_model.dart ✅
│   ├── user_model.dart
│   ├── chat_room_model.dart
│   └── message_model.dart ✅
├── repositories/
│   ├── product_repository.dart ✅
│   ├── auth_repository.dart ✅
│   ├── chat_repository.dart ✅
│   └── storage_repository.dart ✅
├── providers/
│   ├── auth_provider.dart ✅
│   ├── product_provider.dart ✅
│   └── chat_provider.dart
├── screens/
│   ├── splash_screen.dart ✅
│   ├── auth/
│   │   ├── login_screen.dart ✅
│   │   └── signup_screen.dart
│   ├── home/
│   │   ├── home_screen.dart ✅
│   │   ├── home_tab.dart ✅
│   │   ├── community_tab.dart
│   │   ├── nearby_tab.dart
│   │   ├── chat_tab.dart ✅
│   │   └── profile_tab.dart ✅
│   ├── product/
│   │   ├── product_detail_screen.dart ✅
│   │   └── write_product_screen.dart ✅
│   └── chat/
│       └── chat_room_screen.dart ✅
└── widgets/
    ├── product_item.dart ✅
    ├── message_bubble.dart ✅
    └── loading_skeleton.dart
```

---

## ⚠️ 주의사항 (Important Notes)

### 1. 환경 변수
```
.env 파일에 Supabase URL과 Anon Key 저장
.gitignore에 .env 추가
```

### 2. 권한 설정
```
android/app/build.gradle
ios/Runner/Info.plist
- 카메라 권한
- 갤러리 권한
- 위치 권한 (향후)
```

### 3. Supabase RLS 정책
```
모든 테이블에 RLS 활성화
적절한 정책 설정 (SELECT, INSERT, UPDATE, DELETE)
```

### 4. 에러 처리
```dart
// 모든 Supabase 호출은 try-catch로 감싸기
try {
  // Supabase 호출
} catch (e) {
  // 에러 처리
  print('Error: $e');
}
```

---

## 📚 참고 자료

- Supabase Flutter 공식문서: https://supabase.com/docs/reference/flutter
- Flutter 공식문서: https://flutter.dev/docs
- Riverpod 가이드: https://riverpod.dev
- Dart 스타일 가이드: https://dart.dev/guides/language/effective-dart

---

**Document Version:** 2.0
**Last Updated:** 2025-12-09
**Status:** 📋 Ready for Implementation
