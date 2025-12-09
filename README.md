# MyKarrotClone - Flutter 당근마켓 클론

> **Flutter를 사용한 지역 기반 중고거래 마켓플레이스**

## 📱 프로젝트 개요

MyKarrotClone은 당근마켓을 모델로 한 Flutter 기반 모바일 애플리케이션입니다.
사용자들이 지역 기반으로 중고 물품을 거래할 수 있는 플랫폼입니다.

### 주요 기능
- ✅ 지역 기반 상품 마켓플레이스
- ✅ 실시간 1:1 채팅
- ✅ 사용자 프로필 & 평점 시스템
- ✅ 위치 기반 서비스
- ✅ 상품 검색 & 필터링
- ✅ 거래 관리 시스템

## 🚀 빠른 시작

### 전제 조건
- Flutter 3.0+
- Dart 3.0+
- Git

### 설치 및 실행

```bash
# 1. 의존성 설치
flutter pub get

# 2. 코드 생성 (Riverpod, Freezed 등)
flutter pub run build_runner build --delete-conflicting-outputs

# 3. 앱 실행
flutter run
```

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

### 상태 관리
- **Riverpod**: 프로바이더 기반의 현대적 상태 관리

### UI & 디자인
- **Flutter Material 3**: 최신 디자인 시스템
- **Google Fonts**: 고품질 폰트
- **ScreenUtil**: 반응형 디자인

### 네비게이션
- **GoRouter**: 선언적 라우팅

### 데이터 통신
- **Dio**: HTTP 클라이언트
- **JSON Serializable**: JSON 직렬화

### 로컬 저장소
- **SQLite**: 구조화된 데이터
- **Hive**: 키-값 저장소
- **Flutter Secure Storage**: 보안 저장소

### 기타
- **Freezed**: 불변 클래스 생성
- **Logger**: 로깅
- **Get It**: 의존성 주입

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
