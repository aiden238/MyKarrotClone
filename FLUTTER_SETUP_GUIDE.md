# Flutter SDK 설치 가이드

## 방법 1: 수동 설치 (권장)

### 1단계: Flutter SDK 다운로드
1. [Flutter 공식 사이트](https://docs.flutter.dev/get-started/install/windows) 방문
2. "Get the Flutter SDK" 섹션에서 최신 stable 버전 다운로드
3. 다운로드한 zip 파일을 `C:\src\flutter`에 압축 해제

### 2단계: 환경 변수 설정
PowerShell(관리자 권한)에서 실행:

```powershell
# Flutter bin 폴더를 PATH에 추가
$env:Path += ";C:\src\flutter\bin"

# 영구적으로 설정 (시스템 환경 변수)
[System.Environment]::SetEnvironmentVariable('Path', $env:Path + ';C:\src\flutter\bin', [System.EnvironmentVariableTarget]::Machine)
```

또는 GUI 방법:
1. `제어판` → `시스템` → `고급 시스템 설정` → `환경 변수`
2. `시스템 변수`의 `Path` 선택 → `편집`
3. `새로 만들기` → `C:\src\flutter\bin` 입력
4. PowerShell 재시작

### 3단계: Flutter Doctor 실행
```powershell
flutter doctor
```

### 4단계: Android Studio 설치 (선택사항)
- Android 에뮬레이터 사용 시 필요
- [Android Studio 다운로드](https://developer.android.com/studio)

### 5단계: VS Code Flutter 확장 설치
```powershell
code --install-extension Dart-Code.flutter
```

---

## 방법 2: Chocolatey로 설치

### 1단계: Chocolatey 설치
PowerShell(관리자 권한)에서 실행:

```powershell
Set-ExecutionPolicy Bypass -Scope Process -Force
[System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072
iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))
```

### 2단계: Flutter 설치
```powershell
choco install flutter
```

### 3단계: 설치 확인
```powershell
flutter doctor
```

---

## 프로젝트 설정

### 1. 의존성 설치
```powershell
cd C:\AIDEN_PROJECT\MyKarrotClone
flutter pub get
```

### 2. Freezed 코드 생성
```powershell
flutter pub run build_runner build --delete-conflicting-outputs
```

### 3. 앱 실행 (Chrome 웹)
```powershell
flutter run -d chrome
```

### 4. 앱 실행 (Android/iOS)
```powershell
# Android 에뮬레이터 실행 후
flutter run

# 또는 특정 기기 선택
flutter devices
flutter run -d <device-id>
```

---

## 현재 프로젝트 상태

### ✅ 완료된 작업
1. **OOP 리팩토링 완료**
   - 4개 Freezed 모델 생성 (`ProductModel`, `UserModel`, `ChatRoomModel`, `MessageModel`)
   - 11개 재사용 위젯 분리:
     - `ProductCard` - 상품 카드
     - `LocationSelector` - 위치 선택
     - `HomeAppBar` - 홈 AppBar
     - `CustomBottomNavigationBar` - 하단 네비게이션
     - `SellerProfile` - 판매자 프로필
     - `ImageGallery` - 이미지 갤러리
     - `MessageBubble` - 채팅 버블
     - `ChatInputBar` - 채팅 입력창
     - `PhotoUploader` - 사진 업로더
     - `PriceInput` - 가격 입력
   - `HomeScreen` 리팩토링 완료 (단일 책임 원칙 적용)

### 📋 다음 단계
1. **Flutter SDK 설치** (현재 단계)
2. **Freezed 코드 생성** (`build_runner` 실행)
3. **Repository 구현** (Supabase 연동)
4. **Riverpod Provider 구현** (상태 관리)
5. **앱 실행 및 테스트**

---

## 주의사항

### 필수 설정
1. **pubspec.yaml 확인**
   - `freezed_annotation`, `json_annotation` (runtime)
   - `freezed`, `build_runner`, `json_serializable` (dev)
   - `intl` (날짜 포맷용)

2. **build.yaml 생성 필요**
   ```yaml
   targets:
     $default:
       builders:
         freezed:
           enabled: true
         json_serializable:
           enabled: true
   ```

3. **Supabase 환경 변수**
   - `.env` 파일 생성 필요
   ```
   SUPABASE_URL=your_supabase_url
   SUPABASE_ANON_KEY=your_anon_key
   ```

### 트러블슈팅
- `flutter doctor`에서 에러 발생 시 각 항목별 해결책 확인
- Android Studio 없이 웹으로만 실행 가능 (`flutter run -d chrome`)
- Freezed 생성 에러 시 `flutter clean` 후 재시도

---

## 설치 완료 후 명령어

```powershell
# 현재 프로젝트로 이동
cd C:\AIDEN_PROJECT\MyKarrotClone

# 의존성 설치
flutter pub get

# Freezed 코드 생성
flutter pub run build_runner build --delete-conflicting-outputs

# 웹으로 실행 (빠른 테스트)
flutter run -d chrome

# 핫 리로드: r 키
# 핫 리스타트: R 키
# 종료: q 키
```
