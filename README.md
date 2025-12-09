# MyKarrotClone - Flutter 당근마켓 클론

> **Flutter를 사용한 지역 기반 중고거래 마켓플레이스**

## 📱 프로젝트 개요

MyKarrotClone은 당근마켓을 모델로 한 Flutter 기반 모바일 애플리케이션입니다.
사용자들이 지역 기반으로 중고 물품을 거래할 수 있는 플랫폼입니다.

### 주요 기능
- ✅ 지역 기반 상품 마켓플레이스 (Supabase 연동)
- ✅ 동네생활 커뮤니티 (Supabase 연동)
- ✅ 실시간 1:1 채팅
- ✅ OAuth 소셜 로그인 (Google, Apple, Kakao)
- ✅ 상품/커뮤니티 글 작성 (사진 업로드 10장)
- ✅ 카테고리별 필터링 (16개 상품 카테고리)
- ✅ Pull-to-Refresh 데이터 갱신

## 🚀 빠른 시작

### 전제 조건
- Flutter 3.38.4+
- Dart 3.10+
- Supabase 계정
- Git

### 설치 및 실행

```bash
# 1. 저장소 클론
git clone <repository-url>
cd MyKarrotClone

# 2. 의존성 설치
flutter pub get

# 3. 코드 생성 (Riverpod, Freezed 등)
flutter pub run build_runner build --delete-conflicting-outputs

# 4. Supabase 설정
# .env 파일 생성 및 Supabase 자격 증명 입력
# 상세 가이드는 아래 "Supabase 설정" 섹션 참고

# 5. 앱 실행
flutter run -d chrome  # 웹
flutter run -d windows # Windows
flutter run            # 연결된 디바이스
```

## 🔐 Supabase 설정

### 1. Supabase 프로젝트 생성
1. [Supabase](https://supabase.com) 접속 및 로그인
2. "New Project" 클릭
3. 프로젝트 정보 입력:
   - **Project name**: my-karrot-clone
   - **Database Password**: 강력한 비밀번호 설정
   - **Region**: Northeast Asia (Seoul) 권장
4. 프로젝트 생성 완료 대기 (1-2분 소요)

### 2. API 키 확인
1. 프로젝트 대시보드 > **Settings** > **API** 이동
2. **Project URL** 복사
3. **Project API keys**에서 **anon/public** 키 복사

### 3. 환경 변수 설정
프로젝트 루트에 `.env` 파일 생성 (`.env.example` 참고):

```env
SUPABASE_URL=https://your-project-ref.supabase.co
SUPABASE_ANON_KEY=your-anon-public-key-here
```

### 4. 데이터베이스 스키마 생성
1. Supabase 대시보드 > **SQL Editor** 이동
2. `03_SUPABASE_SCHEMA.sql` 파일 내용 전체 복사
3. SQL Editor에 붙여넣기 후 **Run** 실행
4. 테이블 생성 확인: **Table Editor**에서 확인

### 5. OAuth Provider 설정 (선택사항)
**Google 로그인**:
1. Settings > Authentication > Providers
2. Google 활성화
3. Client ID, Secret 입력

**Kakao/Apple** 동일한 방식으로 설정 가능

자세한 설치 가이드는 [`FLUTTER_SETUP.md`](./FLUTTER_SETUP.md) 참고

## 📂 프로젝트 구조

```
lib/
├── main.dart                 # 앱 진입점
├── config/                   # 설정 (테마, 라우팅, 상수)
├── data/                     # 데이터 계층 (API, DB, 모델)
├── domain/                   # 도메인 계층 (엔티티, 유즈케이스)
├── presentation/             # UI 계층 (화면, 위젯, 상태관리)
└── utils/                    # 유틸리티 (확장, 헬퍼, 검증)
```

각 계층의 역할:
- **Config**: 앱 전역 설정 (테마, 라우트, 상수)
- **Data**: 데이터 소스, 모델, 저장소
- **Domain**: 비즈니스 로직, 엔티티
- **Presentation**: UI, 위젯, 상태 관리 (Riverpod)

## 🔧 기술 스택

### 백엔드 & 데이터베이스
- **Supabase 2.10.3**: PostgreSQL 기반 BaaS
  - 실시간 데이터 동기화
  - Row Level Security (RLS)
  - OAuth 인증 통합

### 상태 관리
- **Riverpod 2.6.1**: 프로바이더 기반 상태 관리
- **riverpod_annotation**: 코드 생성 기반 Provider

### UI & 디자인
- **Flutter Material 3**: 최신 디자인 시스템
- **Google Fonts 6.3.3**: 고품질 폰트
- **flutter_screenutil 5.9.3**: 반응형 디자인
- **cached_network_image 3.4.1**: 이미지 캐싱
- **shimmer 3.0.0**: 스켈레톤 로딩

### 데이터 모델링
- **Freezed 2.5.2**: 불변 클래스 & Union types
- **json_serializable 6.8.0**: JSON 직렬화/역직렬화
- **build_runner 2.4.13**: 코드 생성

### 파일 & 미디어
- **file_picker 5.5.0**: 이미지 업로드 (최대 10장)
- **lottie 2.7.0**: 애니메이션

### 국제화 & 포맷팅
- **intl 0.19.0**: 날짜/시간 포맷 (한국어 지원)
- **flutter_dotenv 5.1.0**: 환경 변수 관리

## 📋 개발 로드맵

개발 계획은 [`DEV_PLAN.md`](./DEV_PLAN.md) 참고

### Phase 1: 기초 공사 ✅
- 프로젝트 구조 설정
- 테마 & 네비게이션
- 상태 관리 기초

### Phase 2-6: 기능 구현
- 인증 & 사용자 관리
- 마켓플레이스
- 채팅 & 거래
- 마이페이지 & 커뮤니티
- 테스트 & 배포

## 📋 행동 지침

프로젝트 규칙 및 코드 스타일은 [`PROJECT_RULES.md`](./PROJECT_RULES.md) 참고

### 핵심 원칙
1. **정확성**: 모든 코드는 테스트 후 제공
2. **완결성**: 작업은 완료까지 계속 진행
3. **간결성**: 불필요한 설명 제거
4. **일관성**: 기존 코드와 일관성 유지
5. **투명성**: 결정 사항 명시

## 🗂️ 데이터 모델

데이터 구조는 [`DATA_MODELS.md`](./DATA_MODELS.md) 참고

### 주요 엔티티
- **User**: 사용자 정보
- **Product**: 상품
- **Chat**: 채팅
- **Order**: 주문
- **Review**: 리뷰
- **Like**: 찜

## 🧪 테스트

```bash
# 전체 테스트 실행
flutter test

# 특정 파일 테스트
flutter test test/unit/models_test.dart

# 테스트 커버리지
flutter test --coverage
```

## 📚 커밋 규칙

```
feat: 새 기능 추가
fix: 버그 수정
refactor: 코드 리팩토링
style: 포맷팅
docs: 문서 수정
test: 테스트 코드
chore: 의존성/설정 변경
```

예시:
```
feat: 상품 검색 기능 구현

- 검색 화면 UI 추가
- 검색 API 연동
- 최근 검색어 캐싱
```

## 🔐 보안

- API 키는 `.env` 파일로 관리 (`.gitignore`에 추가)
- 민감한 정보는 `flutter_secure_storage` 사용
- 입력값 검증 필수

## 📞 연락처 & 지원

- 프로젝트 관리: [`DEV_PLAN.md`](./DEV_PLAN.md)
- 문제 보고: GitHub Issues
- 토론: GitHub Discussions

## 📜 라이선스

이 프로젝트는 교육 목적으로 제작되었습니다.

---

**마지막 업데이트**: 2025-12-09
