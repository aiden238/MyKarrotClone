# DATA_MODELS.md - 데이터 구조 및 모델 정의

## 📊 핵심 엔티티

### 1. User (사용자)
```dart
{
  id: String,                    // 고유 ID
  email: String,                 // 이메일
  phoneNumber: String,           // 휴대폰 번호
  username: String,              // 사용자명
  profileImageUrl: String?,      // 프로필 이미지
  displayName: String,           // 표시 이름
  bio: String?,                  // 자기소개
  location: Location,            // 주소 (위도, 경도)
  address: String,               // 상세 주소
  isVerified: bool,              // 본인 인증 여부
  rating: double,                // 평점 (0-5)
  reviewCount: int,              // 리뷰 수
  createdAt: DateTime,           // 가입 날짜
  updatedAt: DateTime,           // 수정 날짜
}
```

### 2. Product (상품)
```dart
{
  id: String,                    // 고유 ID
  sellerId: String,              // 판매자 ID
  title: String,                 // 상품명
  description: String,           // 상품 설명
  category: String,              // 카테고리
  subcategory: String?,          // 세부 카테고리
  price: int,                    // 가격 (단위: 원)
  images: List<String>,          // 이미지 URL 리스트
  location: Location,            // 판매 위치
  address: String,               // 상세 주소
  status: ProductStatus,         // 상태 (판매중, 예약중, 거래완료)
  views: int,                    // 조회수
  likes: int,                    // 찜 수
  condition: String,             // 상품 상태 (새것, 거의새것, 중고, 많이사용)
  tags: List<String>,            // 태그
  createdAt: DateTime,           // 작성 날짜
  updatedAt: DateTime,           // 수정 날짜
  isPurchased: bool,             // 구매 완료 여부
}

enum ProductStatus {
  available,     // 판매중
  reserved,      // 예약중
  sold,          // 거래완료
}
```

### 3. Chat (채팅)
```dart
{
  id: String,                    // 고유 ID
  productId: String,             // 상품 ID
  senderId: String,              // 발신자 ID
  recipientId: String,           // 수신자 ID
  lastMessage: String,           // 마지막 메시지
  lastMessageTime: DateTime,     // 마지막 메시지 시간
  unreadCount: int,              // 읽지 않은 메시지 수
  createdAt: DateTime,           // 채팅 생성 날짜
}

Message {
  id: String,                    // 고유 ID
  chatId: String,                // 채팅 ID
  senderId: String,              // 발신자 ID
  content: String,               // 메시지 내용
  imageUrl: String?,             // 이미지 URL
  isRead: bool,                  // 읽음 여부
  createdAt: DateTime,           // 메시지 시간
}
```

### 4. Order (주문)
```dart
{
  id: String,                    // 고유 ID
  productId: String,             // 상품 ID
  buyerId: String,               // 구매자 ID
  sellerId: String,              // 판매자 ID
  amount: int,                   // 결제 금액
  status: OrderStatus,           // 주문 상태
  paymentMethod: String,         // 결제 수단
  transactionId: String,         // 거래 ID
  deliveryAddress: String,       // 배송 주소
  createdAt: DateTime,           // 주문 날짜
  completedAt: DateTime?,        // 완료 날짜
}

enum OrderStatus {
  pending,       // 대기중
  confirmed,     // 확인됨
  shipped,       // 배송중
  delivered,     // 배송완료
  cancelled,     // 취소됨
}
```

### 5. Review (리뷰)
```dart
{
  id: String,                    // 고유 ID
  orderId: String,               // 주문 ID
  productId: String,             // 상품 ID
  reviewerId: String,            // 리뷰작성자 ID
  rating: int,                   // 평점 (1-5)
  title: String,                 // 제목
  content: String,               // 내용
  imageUrls: List<String>?,      // 이미지 URL 리스트
  createdAt: DateTime,           // 작성 날짜
}
```

### 6. Location (위치)
```dart
{
  latitude: double,              // 위도
  longitude: double,             // 경도
  address: String,               // 주소
  city: String,                  // 시/도
  district: String,              // 구/군
  neighborhood: String,          // 동/면
}
```

### 7. Notification (알림)
```dart
{
  id: String,                    // 고유 ID
  userId: String,                // 사용자 ID
  type: NotificationType,        // 알림 타입
  title: String,                 // 제목
  body: String,                  // 내용
  relatedId: String?,            // 관련 ID (상품, 채팅 등)
  isRead: bool,                  // 읽음 여부
  createdAt: DateTime,           // 생성 날짜
}

enum NotificationType {
  chat,          // 채팅 메시지
  order,         // 주문 관련
  review,        // 리뷰
  like,          // 찜
  system,        // 시스템 알림
}
```

### 8. Like/Bookmark (찜)
```dart
{
  id: String,                    // 고유 ID
  userId: String,                // 사용자 ID
  productId: String,             // 상품 ID
  createdAt: DateTime,           // 생성 날짜
}
```

---

## 🔗 관계도 (ER Diagram)

```
User (1) ──── (N) Product
         └──── (N) Order
         └──── (N) Chat
         └──── (N) Review
         └──── (N) Like

Product (1) ──── (N) Order
         └──── (N) Chat
         └──── (N) Review
         └──── (N) Like

Order (1) ──── (N) Review

Chat (1) ──── (N) Message
```

---

## 📝 API 응답 구조

### 성공 응답
```json
{
  "success": true,
  "data": { /* 데이터 객체 */ },
  "message": "요청이 성공했습니다"
}
```

### 에러 응답
```json
{
  "success": false,
  "error": {
    "code": "ERROR_CODE",
    "message": "에러 메시지"
  }
}
```

### 목록 응답
```json
{
  "success": true,
  "data": [
    { /* 항목 */ }
  ],
  "pagination": {
    "page": 1,
    "pageSize": 20,
    "totalItems": 100,
    "totalPages": 5
  }
}
```

---

## 🗄️ 로컬 데이터베이스 스키마

### SQLite / Hive 테이블
- `users`: 사용자 정보 (캐싱)
- `products`: 상품 정보 (캐싱)
- `chats`: 채팅 목록
- `messages`: 채팅 메시지
- `likes`: 찜한 상품
- `notifications`: 알림

---

## 🔐 보안 & 암호화

- API 응답은 HTTPS 사용
- 민감한 정보 (비밀번호, 토큰)은 암호화
- 로컬 저장소는 `flutter_secure_storage` 사용

---

**마지막 업데이트**: 2025-12-09
