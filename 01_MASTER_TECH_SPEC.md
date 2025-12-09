# 📑 Master Technical Specification: Karrot Clone (Supabase Edition)

> **Role:** CTO / Senior Mobile Architect
> **Target:** Production-Ready Flutter App with Supabase Backend
> **Stack:** Flutter (Frontend) + Supabase (Backend: Auth, DB, Storage, Realtime)
> **Last Updated:** 2025-12-09

---

## 1. 프로젝트 개요 (Project Overview)

### 1.1 목표 (Objectives)
- ✅ Supabase를 활용하여 **회원가입 → 상품 등록 → 실시간 채팅**까지 가능한 완전한 당근마켓 클론 앱 구현
- ✅ 지역 기반 중고거래 마켓플레이스의 핵심 기능 실현
- ✅ 프로덕션 수준의 보안, 성능, 확장성 확보

### 1.2 핵심 기술 스택 (Tech Stack)

| 영역 | 기술 | 용도 |
|------|------|------|
| **Frontend** | Flutter 3.x | iOS/Android 크로스 플랫폼 |
| **State Management** | Riverpod | 상태 관리 & 의존성 주입 |
| **Backend** | Supabase | 모든 백엔드 기능 통합 |
| **Database** | PostgreSQL | 관계형 데이터 저장 |
| **Authentication** | Supabase Auth | 카카오 로그인, 휴대폰 인증 |
| **File Storage** | Supabase Storage | 이미지/파일 업로드 |
| **Realtime** | Supabase Realtime | 채팅 메시지 실시간 동기화 |
| **HTTP Client** | Dio | REST API 호출 |
| **Local Storage** | Hive | 로컬 캐싱 |

---

## 2. 시스템 아키텍처 (System Architecture)

### 2.1 아키텍처 패턴: Clean MVVM

```
┌─────────────────────────────────────────────────┐
│              Presentation Layer                 │
│  (Screens, Widgets, UI Components)              │
└────────────┬────────────────────────────────────┘
             │
┌────────────▼────────────────────────────────────┐
│           State Management Layer                 │
│  (Riverpod Providers = ViewModel)                │
└────────────┬────────────────────────────────────┘
             │
┌────────────▼────────────────────────────────────┐
│            Repository Layer                      │
│  (Business Logic, CRUD Operations)              │
└────────────┬────────────────────────────────────┘
             │
┌────────────▼────────────────────────────────────┐
│         Data Layer (Supabase Client)             │
│  (API, Database, Auth, Storage, Realtime)       │
└─────────────────────────────────────────────────┘
```

### 2.2 디렉터리 구조 (Folder Structure)

```
MyKarrotClone/
│
├── lib/
│   ├── main.dart                          # ⭐ 앱 진입점 (Supabase 초기화)
│   │
│   ├── config/
│   │   ├── supabase/
│   │   │   ├── supabase_config.dart       # Supabase 클라이언트 초기화
│   │   │   ├── supabase_client.dart       # Supabase 싱글톤 인스턴스
│   │   │   └── constants.dart             # API Keys, URLs
│   │   ├── theme/
│   │   │   ├── app_theme.dart
│   │   │   ├── colors.dart
│   │   │   └── typography.dart
│   │   ├── router/
│   │   │   └── app_router.dart            # GoRouter 설정
│   │   └── constants/
│   │       ├── app_constants.dart
│   │       └── error_messages.dart
│   │
│   ├── models/                            # 📦 Data Models (freezed)
│   │   ├── user/
│   │   │   └── user_model.dart
│   │   ├── product/
│   │   │   └── product_model.dart
│   │   ├── chat/
│   │   │   ├── chat_room_model.dart
│   │   │   └── message_model.dart
│   │   └── common/
│   │       └── error_model.dart
│   │
│   ├── repository/                        # 🏗️ Repository Layer (Supabase CRUD)
│   │   ├── auth_repository.dart           # 인증 관련 (로그인, 회원가입)
│   │   ├── user_repository.dart           # 사용자 정보 (프로필)
│   │   ├── product_repository.dart        # 상품 (생성, 조회, 수정, 삭제)
│   │   ├── chat_repository.dart           # 채팅 (메시지, 실시간)
│   │   └── storage_repository.dart        # 파일 업로드 (이미지)
│   │
│   ├── providers/                         # 🔧 State Management (Riverpod)
│   │   ├── auth_provider.dart             # 로그인 상태
│   │   ├── user_provider.dart             # 사용자 정보
│   │   ├── product_provider.dart          # 상품 목록, 필터
│   │   ├── chat_provider.dart             # 채팅 메시지
│   │   ├── location_provider.dart         # 위치 서비스
│   │   └── image_upload_provider.dart     # 이미지 업로드
│   │
│   ├── screens/                           # 📱 UI Screens
│   │   ├── auth/
│   │   │   ├── login_screen.dart          # 로그인
│   │   │   ├── phone_auth_screen.dart     # 휴대폰 인증
│   │   │   ├── signup_screen.dart         # 회원가입
│   │   │   └── profile_setup_screen.dart  # 프로필 설정
│   │   │
│   │   ├── home/
│   │   │   ├── home_screen.dart           # 메인 화면 (상품 리스트)
│   │   │   ├── product_detail_screen.dart # 상품 상세 정보
│   │   │   ├── category_screen.dart       # 카테고리
│   │   │   └── search_screen.dart         # 검색
│   │   │
│   │   ├── write/
│   │   │   ├── product_write_screen.dart  # 상품 등록 (이미지 업로드)
│   │   │   └── image_picker_screen.dart   # 이미지 선택
│   │   │
│   │   ├── chat/
│   │   │   ├── chat_list_screen.dart      # 채팅 목록
│   │   │   ├── chat_detail_screen.dart    # 채팅 상세 (Realtime)
│   │   │   └── chat_input_widget.dart     # 메시지 입력
│   │   │
│   │   ├── profile/
│   │   │   ├── profile_screen.dart        # 마이페이지
│   │   │   ├── my_products_screen.dart    # 내가 판매하는 상품
│   │   │   └── liked_products_screen.dart # 찜한 상품
│   │   │
│   │   └── common/
│   │       ├── splash_screen.dart         # 스플래시
│   │       └── error_screen.dart          # 에러 화면
│   │
│   ├── widgets/                           # 🎨 Reusable Widgets
│   │   ├── common/
│   │   │   ├── app_bar_custom.dart
│   │   │   ├── bottom_nav_bar.dart
│   │   │   ├── loading_indicator.dart
│   │   │   └── error_widget.dart
│   │   │
│   │   ├── product/
│   │   │   ├── product_card.dart          # 상품 카드
│   │   │   ├── product_grid.dart          # 상품 그리드
│   │   │   └── price_tag.dart
│   │   │
│   │   └── chat/
│   │       ├── message_bubble.dart        # 메시지 버블
│   │       └── chat_list_tile.dart
│   │
│   ├── utils/                             # 🔨 Utilities
│   │   ├── extensions/
│   │   │   ├── string_extensions.dart
│   │   │   ├── date_extensions.dart
│   │   │   └── num_extensions.dart
│   │   ├── helpers/
│   │   │   ├── logger.dart
│   │   │   ├── date_formatter.dart        # 날짜 포맷
│   │   │   ├── currency_formatter.dart    # 가격 포맷
│   │   │   └── location_helper.dart       # 위치 관련
│   │   ├── validators/
│   │   │   └── form_validators.dart
│   │   └── exceptions/
│   │       └── app_exceptions.dart
│   │
│   └── services/                          # 🔌 Services
│       ├── supabase_service.dart          # Supabase 호출 로직
│       ├── location_service.dart          # 위치 서비스
│       └── notification_service.dart      # 푸시 알림
│
├── assets/
│   ├── images/
│   ├── icons/
│   └── fonts/
│
├── test/
│   ├── unit/
│   ├── widget/
│   └── integration/
│
├── pubspec.yaml
├── .env.example
├── .gitignore
├── analysis_options.yaml
│
├── 01_MASTER_TECH_SPEC.md                # 📋 이 파일
├── 02_SUPABASE_SETUP.md                  # Supabase 설정 가이드
├── 03_DATABASE_SCHEMA.md                 # DB 스키마 정의
├── 04_API_ENDPOINTS.md                   # API 엔드포인트 명세
├── DEV_PLAN.md
├── PROJECT_RULES.md
└── DATA_MODELS.md
```

---

## 3. Supabase 통합 가이드 (Supabase Integration)

### 3.1 Supabase 프로젝트 설정

**Step 1: Supabase 프로젝트 생성**
1. https://supabase.com 접속 → 프로젝트 생성
2. Project URL과 Anon Key 저장
3. Database 활성화 (자동 PostgreSQL)

**Step 2: 환경 변수 설정 (.env)**
```env
SUPABASE_URL=https://your-project.supabase.co
SUPABASE_ANON_KEY=your-anon-key-here
SUPABASE_SERVICE_KEY=your-service-key-here
KAKAO_APP_ID=your-kakao-app-id
KAKAO_REDIRECT_URI=your-app-redirect-uri
```

### 3.2 Supabase 클라이언트 초기화

**`lib/config/supabase/supabase_client.dart`**
```dart
import 'package:supabase_flutter/supabase_flutter.dart';

final supabaseClient = Supabase.instance.client;

Future<void> initSupabase() async {
  await Supabase.initialize(
    url: 'https://your-project.supabase.co',
    anonKey: 'your-anon-key',
  );
}
```

### 3.3 Database 테이블 생성

**핵심 테이블 (SQL):**

```sql
-- Users 테이블
CREATE TABLE users (
  id UUID PRIMARY KEY DEFAULT auth.uid(),
  email TEXT UNIQUE NOT NULL,
  phone_number TEXT,
  display_name TEXT,
  bio TEXT,
  profile_image_url TEXT,
  location_latitude DECIMAL(10, 8),
  location_longitude DECIMAL(11, 8),
  rating DECIMAL(3, 2) DEFAULT 5.0,
  review_count INT DEFAULT 0,
  is_verified BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

-- Products 테이블
CREATE TABLE products (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  seller_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  title TEXT NOT NULL,
  description TEXT,
  category TEXT NOT NULL,
  price INT NOT NULL,
  images JSONB, -- URL 배열
  location_latitude DECIMAL(10, 8),
  location_longitude DECIMAL(11, 8),
  status TEXT CHECK (status IN ('available', 'reserved', 'sold')) DEFAULT 'available',
  views INT DEFAULT 0,
  likes INT DEFAULT 0,
  condition TEXT CHECK (condition IN ('new', 'almost_new', 'used', 'well_used')) DEFAULT 'used',
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

-- Messages 테이블 (Realtime 채팅)
CREATE TABLE messages (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  room_id UUID NOT NULL,
  sender_id UUID NOT NULL REFERENCES users(id),
  content TEXT NOT NULL,
  image_url TEXT,
  is_read BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT NOW()
);

-- Chat Rooms 테이블
CREATE TABLE chat_rooms (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  product_id UUID NOT NULL REFERENCES products(id),
  buyer_id UUID NOT NULL REFERENCES users(id),
  seller_id UUID NOT NULL REFERENCES users(id),
  last_message TEXT,
  last_message_at TIMESTAMP,
  created_at TIMESTAMP DEFAULT NOW()
);

-- Likes 테이블 (찜)
CREATE TABLE likes (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  product_id UUID NOT NULL REFERENCES products(id) ON DELETE CASCADE,
  created_at TIMESTAMP DEFAULT NOW(),
  UNIQUE(user_id, product_id)
);
```

---

## 4. 인증 시스템 (Authentication)

### 4.1 인증 방식

| 방식 | 구현 | 특징 |
|------|------|------|
| **카카오 로그인** | OAuth 2.0 | 사용자 친화적 |
| **휴대폰 인증** | SMS OTP | 비회원도 가능 |
| **이메일** | 이메일 + 비밀번호 | 선택사항 |

### 4.2 인증 흐름

```
[스플래시] → [로그인 여부 확인]
             ├─ 로그인 상태 → [홈 화면]
             └─ 미로그인 상태 → [로그인 선택화면]
                                ├─ [카카오 로그인]
                                ├─ [휴대폰 인증]
                                └─ [이메일 회원가입]
```

### 4.3 코드 예시: 카카오 로그인

**`lib/repository/auth_repository.dart`**
```dart
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthRepository {
  final _supabase = Supabase.instance.client;

  // 카카오 로그인
  Future<User?> signInWithKakao() async {
    try {
      final response = await _supabase.auth.signInWithOAuth(
        OAuthProvider.kakao,
        redirectTo: 'com.example.mykarrotclone://auth-callback',
      );
      return response.user;
    } catch (e) {
      throw Exception('카카오 로그인 실패: $e');
    }
  }

  // 휴대폰 인증
  Future<void> sendOTP(String phoneNumber) async {
    try {
      await _supabase.auth.signInWithOtp(
        phone: phoneNumber,
      );
    } catch (e) {
      throw Exception('OTP 전송 실패: $e');
    }
  }

  // OTP 검증
  Future<User?> verifyOTP(String phoneNumber, String token) async {
    try {
      final response = await _supabase.auth.verifyOTP(
        phone: phoneNumber,
        token: token,
        type: OtpType.sms,
      );
      return response.user;
    } catch (e) {
      throw Exception('OTP 검증 실패: $e');
    }
  }

  // 로그아웃
  Future<void> signOut() async {
    await _supabase.auth.signOut();
  }

  // 현재 사용자
  User? getCurrentUser() => _supabase.auth.currentUser;
}
```

---

## 5. 데이터 모델 (Data Models)

### 5.1 User 모델

**`lib/models/user/user_model.dart`**
```dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
class UserModel with _$UserModel {
  const factory UserModel({
    required String id,
    required String email,
    String? phoneNumber,
    String? displayName,
    String? bio,
    String? profileImageUrl,
    double? locationLatitude,
    double? locationLongitude,
    @Default(5.0) double rating,
    @Default(0) int reviewCount,
    @Default(false) bool isVerified,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}
```

### 5.2 Product 모델

**`lib/models/product/product_model.dart`**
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
    String? description,
    required String category,
    required int price,
    List<String>? images,
    double? locationLatitude,
    double? locationLongitude,
    @Default('available') String status, // available, reserved, sold
    @Default(0) int views,
    @Default(0) int likes,
    @Default('used') String condition, // new, almost_new, used, well_used
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ProductModel;

  factory ProductModel.fromJson(Map<String, dynamic> json) =>
      _$ProductModelFromJson(json);
}
```

### 5.3 Message 모델

**`lib/models/chat/message_model.dart`**
```dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'message_model.freezed.dart';
part 'message_model.g.dart';

@freezed
class MessageModel with _$MessageModel {
  const factory MessageModel({
    required String id,
    required String roomId,
    required String senderId,
    required String content,
    String? imageUrl,
    @Default(false) bool isRead,
    required DateTime createdAt,
  }) = _MessageModel;

  factory MessageModel.fromJson(Map<String, dynamic> json) =>
      _$MessageModelFromJson(json);
}
```

---

## 6. Repository 패턴 (Data Access Layer)

### 6.1 목적
- Supabase와의 모든 통신을 중앙화
- 재사용 가능한 CRUD 인터페이스 제공
- 에러 처리 및 로깅 통합

### 6.2 예시: Product Repository

**`lib/repository/product_repository.dart`**
```dart
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:my_karrot_clone/models/product/product_model.dart';

class ProductRepository {
  final _supabase = Supabase.instance.client;
  static const String _tableName = 'products';

  // 상품 생성
  Future<ProductModel> createProduct(ProductModel product) async {
    try {
      final response = await _supabase
          .from(_tableName)
          .insert(product.toJson())
          .select()
          .single();
      return ProductModel.fromJson(response);
    } catch (e) {
      throw Exception('상품 생성 실패: $e');
    }
  }

  // 상품 조회
  Future<ProductModel> getProduct(String id) async {
    try {
      final response = await _supabase
          .from(_tableName)
          .select()
          .eq('id', id)
          .single();
      return ProductModel.fromJson(response);
    } catch (e) {
      throw Exception('상품 조회 실패: $e');
    }
  }

  // 상품 목록 조회 (필터링)
  Future<List<ProductModel>> getProducts({
    String? category,
    int? maxPrice,
    int? limit = 20,
    int? offset = 0,
  }) async {
    try {
      var query = _supabase.from(_tableName).select();

      if (category != null) {
        query = query.eq('category', category);
      }
      if (maxPrice != null) {
        query = query.lte('price', maxPrice);
      }

      query = query.order('created_at', ascending: false)
          .range(offset ?? 0, (offset ?? 0) + (limit ?? 20));

      final response = await query;
      return (response as List)
          .map((e) => ProductModel.fromJson(e))
          .toList();
    } catch (e) {
      throw Exception('상품 목록 조회 실패: $e');
    }
  }

  // 상품 수정
  Future<ProductModel> updateProduct(String id, ProductModel product) async {
    try {
      final response = await _supabase
          .from(_tableName)
          .update(product.toJson())
          .eq('id', id)
          .select()
          .single();
      return ProductModel.fromJson(response);
    } catch (e) {
      throw Exception('상품 수정 실패: $e');
    }
  }

  // 상품 삭제
  Future<void> deleteProduct(String id) async {
    try {
      await _supabase.from(_tableName).delete().eq('id', id);
    } catch (e) {
      throw Exception('상품 삭제 실패: $e');
    }
  }
}
```

---

## 7. Riverpod 상태 관리 (State Management)

### 7.1 목적
- ViewModel 역할 수행
- UI와 Repository 간의 중간 계층
- 복잡한 상태 관리 단순화

### 7.2 예시: Product Provider

**`lib/providers/product_provider.dart`**
```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_karrot_clone/repository/product_repository.dart';
import 'package:my_karrot_clone/models/product/product_model.dart';

final productRepositoryProvider = Provider((ref) => ProductRepository());

// 상품 목록 프로바이더 (필터 포함)
final productListProvider = FutureProvider.family<
    List<ProductModel>,
    ({String? category, int? maxPrice})>((ref, params) async {
  final repository = ref.watch(productRepositoryProvider);
  return repository.getProducts(
    category: params.category,
    maxPrice: params.maxPrice,
  );
});

// 상품 상세 프로바이더
final productDetailProvider =
    FutureProvider.family<ProductModel, String>((ref, id) async {
  final repository = ref.watch(productRepositoryProvider);
  return repository.getProduct(id);
});

// 상품 생성 프로바이더
final createProductProvider =
    FutureProvider.family<ProductModel, ProductModel>((ref, product) async {
  final repository = ref.watch(productRepositoryProvider);
  return repository.createProduct(product);
});
```

---

## 8. 화면 구현 가이드 (Screen Implementation)

### 8.1 홈 화면 (상품 목록)

**`lib/screens/home/home_screen.dart`**
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_karrot_clone/providers/product_provider.dart';
import 'package:my_karrot_clone/widgets/product/product_card.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 상품 목록 조회
    final productList = ref.watch(productListProvider(
      (category: null, maxPrice: null),
    ));

    return Scaffold(
      appBar: AppBar(title: const Text('당근마켓')),
      body: productList.when(
        data: (products) => GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.75,
          ),
          itemCount: products.length,
          itemBuilder: (context, index) => ProductCard(
            product: products[index],
          ),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
    );
  }
}
```

### 8.2 채팅 화면 (Realtime)

**`lib/screens/chat/chat_detail_screen.dart`**
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ChatDetailScreen extends ConsumerWidget {
  final String roomId;

  const ChatDetailScreen({Key? key, required this.roomId}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final supabase = Supabase.instance.client;

    return Scaffold(
      appBar: AppBar(title: const Text('채팅')),
      body: Column(
        children: [
          // Realtime 메시지 스트림
          Expanded(
            child: StreamBuilder(
              stream: supabase
                  .from('messages')
                  .stream(primaryKey: ['id'])
                  .eq('room_id', roomId)
                  .order('created_at'),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                final messages = snapshot.data as List;
                return ListView.builder(
                  itemCount: messages.length,
                  itemBuilder: (context, index) {
                    final message = messages[index];
                    return ListTile(
                      title: Text(message['content']),
                      subtitle: Text(message['created_at']),
                    );
                  },
                );
              },
            ),
          ),
          // 메시지 입력
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: const InputDecoration(
                      hintText: '메시지 입력...',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (text) async {
                      if (text.isNotEmpty) {
                        await supabase.from('messages').insert({
                          'room_id': roomId,
                          'sender_id': supabase.auth.currentUser!.id,
                          'content': text,
                          'created_at': DateTime.now().toIso8601String(),
                        });
                      }
                    },
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
```

---

## 9. 이미지 업로드 (Storage Integration)

### 9.1 Flow

```
사용자 선택 → 이미지 로컬 저장 → Supabase Storage 업로드 → URL 반환 → DB 저장
```

### 9.2 구현

**`lib/repository/storage_repository.dart`**
```dart
import 'dart:io';
import 'package:supabase_flutter/supabase_flutter.dart';

class StorageRepository {
  final _supabase = Supabase.instance.client;

  // 이미지 업로드
  Future<String> uploadImage({
    required File file,
    required String folder, // 'product_images', 'profile_images'
  }) async {
    try {
      final fileName = '${DateTime.now().millisecondsSinceEpoch}_${file.path.split('/').last}';
      final filePath = '$folder/$fileName';

      await _supabase.storage.from('karrot-images').upload(filePath, file);

      final publicUrl = _supabase.storage
          .from('karrot-images')
          .getPublicUrl(filePath);

      return publicUrl;
    } catch (e) {
      throw Exception('이미지 업로드 실패: $e');
    }
  }

  // 이미지 삭제
  Future<void> deleteImage(String imageUrl) async {
    try {
      final filePath = imageUrl.split('karrot-images/').last;
      await _supabase.storage.from('karrot-images').remove([filePath]);
    } catch (e) {
      throw Exception('이미지 삭제 실패: $e');
    }
  }
}
```

---

## 10. 에러 처리 및 로깅 (Error Handling & Logging)

### 10.1 커스텀 Exception

**`lib/utils/exceptions/app_exceptions.dart`**
```dart
class AppException implements Exception {
  final String message;
  final String? code;

  AppException({required this.message, this.code});

  @override
  String toString() => message;
}

class AuthException extends AppException {
  AuthException({required String message}) : super(message: message);
}

class DatabaseException extends AppException {
  DatabaseException({required String message}) : super(message: message);
}

class StorageException extends AppException {
  StorageException({required String message}) : super(message: message);
}
```

### 10.2 로깅

**`lib/utils/helpers/logger.dart`**
```dart
import 'package:logger/logger.dart';

final logger = Logger();

void logInfo(String message) => logger.i(message);
void logError(String message, [dynamic error]) => logger.e(message, error: error);
void logDebug(String message) => logger.d(message);
void logWarning(String message) => logger.w(message);
```

---

## 11. 보안 & 환경 변수 (Security & Environment)

### 11.1 환경 변수 관리

**.env 파일 (절대 커밋 금지)**
```env
SUPABASE_URL=https://your-project.supabase.co
SUPABASE_ANON_KEY=your-anon-key
SUPABASE_SERVICE_KEY=your-service-key
KAKAO_APP_ID=your-kakao-id
KAKAO_REDIRECT_URI=your-redirect-uri
```

### 11.2 .gitignore
```
.env
.env.local
.env.*.local
```

### 11.3 Supabase RLS (Row Level Security) 정책

```sql
-- Users 테이블: 자신의 정보만 볼 수 있음
ALTER TABLE users ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view public profiles" ON users
  FOR SELECT USING (true);

CREATE POLICY "Users can update own profile" ON users
  FOR UPDATE USING (auth.uid() = id);

-- Products 테이블: 모두 볼 수 있지만 수정/삭제는 소유자만
ALTER TABLE products ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Products are viewable by everyone" ON products
  FOR SELECT USING (true);

CREATE POLICY "Products can be updated by owner" ON products
  FOR UPDATE USING (auth.uid() = seller_id);

CREATE POLICY "Products can be deleted by owner" ON products
  FOR DELETE USING (auth.uid() = seller_id);

-- Messages: 채팅 참여자만 볼 수 있음
ALTER TABLE messages ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view messages in their rooms" ON messages
  FOR SELECT USING (
    EXISTS (
      SELECT 1 FROM chat_rooms
      WHERE id = messages.room_id
      AND (buyer_id = auth.uid() OR seller_id = auth.uid())
    )
  );
```

---

## 12. 테스트 전략 (Testing)

### 12.1 단위 테스트 (Unit Tests)

**`test/unit/repository_test.dart`**
```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:my_karrot_clone/repository/product_repository.dart';

void main() {
  group('ProductRepository', () {
    test('getProducts returns a list of products', () async {
      final repo = ProductRepository();
      final products = await repo.getProducts();
      expect(products, isNotEmpty);
    });
  });
}
```

### 12.2 위젯 테스트 (Widget Tests)

```dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('HomeScreen displays product list', (WidgetTester tester) async {
    // 테스트 코드
  });
}
```

---

## 13. 배포 & CI/CD (Deployment & CI/CD)

### 13.1 빌드 명령어

```bash
# Android APK
flutter build apk --release

# Android App Bundle
flutter build appbundle --release

# iOS
flutter build ios --release
```

### 13.2 GitHub Actions (자동 빌드)

**.github/workflows/flutter_build.yml**
```yaml
name: Flutter Build

on:
  push:
    branches: [main, develop]
  pull_request:
    branches: [main, develop]

jobs:
  build:
    runs-on: ubuntu-latest

    steps:
      - uses: actions/checkout@v2
      - uses: subosito/flutter-action@v2
      - run: flutter pub get
      - run: flutter analyze
      - run: flutter test
      - run: flutter build apk --release
```

---

## 14. 성능 최적화 (Performance Optimization)

### 14.1 권장사항

| 항목 | 실천 사항 |
|------|---------|
| **이미지** | 압축, 캐싱, lazy loading |
| **리스트** | 페이지네이션, 무한 스크롤 |
| **위젯** | `const` 생성자 사용 |
| **API** | 요청 최소화, 배치 처리 |
| **로컬 DB** | 인덱싱, 정기적 정리 |

### 14.2 코드 예시: 이미지 캐싱

```dart
CachedNetworkImage(
  imageUrl: 'https://example.com/image.jpg',
  placeholder: (context, url) => const CircularProgressIndicator(),
  errorWidget: (context, url, error) => const Icon(Icons.error),
  cacheManager: CacheManager(
    Config(
      'customCacheKey',
      stalePeriod: const Duration(days: 7),
    ),
  ),
)
```

---

## 15. 문서 & 참고 자료 (Documentation & References)

### 15.1 추가 문서 (이 프로젝트)
- `02_SUPABASE_SETUP.md` - Supabase 상세 설정
- `03_DATABASE_SCHEMA.md` - DB 스키마 전체 명세
- `04_API_ENDPOINTS.md` - REST API 엔드포인트

### 15.2 외부 참고자료
- Flutter 공식문서: https://flutter.dev/docs
- Supabase 문서: https://supabase.com/docs
- Riverpod 가이드: https://riverpod.dev
- Dart 스타일가이드: https://dart.dev/guides/language/effective-dart

---

## 📌 체크리스트 (Implementation Checklist)

### Phase 1: 기초 공사
- [ ] Supabase 프로젝트 생성 및 환경변수 설정
- [ ] Database 스키마 생성
- [ ] 인증 시스템 구현 (카카오, OTP)
- [ ] Repository 패턴 기본 구조
- [ ] Riverpod 프로바이더 설정

### Phase 2: 핵심 기능
- [ ] 회원가입 화면
- [ ] 홈 화면 (상품 목록)
- [ ] 상품 등록 화면 (이미지 업로드)
- [ ] 상품 상세 화면

### Phase 3: 거래 기능
- [ ] 채팅 화면 (Realtime)
- [ ] 찜하기 기능
- [ ] 거래 완료/리뷰

### Phase 4: 마무리
- [ ] 테스트 코드 작성
- [ ] 성능 최적화
- [ ] 배포 (App Store / Google Play)

---

**Document Version:** 1.0
**Last Updated:** 2025-12-09
**Maintained By:** CTO / Senior Mobile Architect
