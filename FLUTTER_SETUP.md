# Flutter SDK 설치 가이드

## 📦 시스템 요구사항

- **OS**: Windows 10 이상 (64-bit)
- **디스크 공간**: 최소 2GB
- **Git**: 설치되어있어야 함

## 🔧 Windows에서 Flutter 설치

### 방법 1: 자동 설치 (권장)
```powershell
# Chocolatey 설치 (관리자 권한 필수)
Set-ExecutionPolicy Bypass -Scope Process -Force; 
[System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072; 
iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))

# Flutter 설치
choco install flutter
```

### 방법 2: 수동 설치
1. **Flutter SDK 다운로드**
   - 링크: https://flutter.dev/docs/development/tools/sdk/releases
   - **최신 안정 버전** 다운로드 (예: flutter_windows_3.x.x-stable.zip)

2. **압축 해제**
   ```powershell
   # 예시: C:\flutter에 압축 해제
   Expand-Archive -Path flutter_windows_3.x.x-stable.zip -DestinationPath C:\
   ```

3. **환경 변수 설정**
   ```powershell
   # PowerShell (관리자 권한)
   [Environment]::SetEnvironmentVariable("FLUTTER_HOME", "C:\flutter", [EnvironmentVariableTarget]::Machine)
   [Environment]::SetEnvironmentVariable("Path", "$env:Path;C:\flutter\bin", [EnvironmentVariableTarget]::Machine)
   ```

4. **Android SDK 설정** (필요한 경우)
   ```powershell
   # Android Studio 설치 후
   flutter config --android-studio-path="C:\Program Files\Android\Android Studio"
   ```

## ✅ 설치 확인

```powershell
# Flutter 버전 확인
flutter --version

# 의존성 체크
flutter doctor

# 출력 예시:
# Doctor summary (to see all details, run flutter doctor -v):
# [✓] Flutter (Channel stable, 3.x.x, on Windows 11 (build 22xxxx), locale ko-KR)
# [✓] Windows Version (Installed version of Windows is version 10 or newer)
# [✓] Android toolchain - develop for Android devices
# [✓] Chrome - develop for web
# [!] Visual Studio - develop for Windows (partially installed)
```

## 🚀 프로젝트 설정

프로젝트 디렉토리로 이동 후:

```powershell
cd c:\AIDEN_PROJECT\MyKarrotClone

# 의존성 설치
flutter pub get

# 코드 생성 (freezed, riverpod_generator 등)
flutter pub run build_runner build --delete-conflicting-outputs

# 분석
flutter analyze

# (선택사항) 에뮬레이터 시작
flutter emulators --launch <emulator_name>

# 앱 실행
flutter run
```

## 📝 주요 명령어

```powershell
# 의존성 업데이트
flutter pub upgrade

# 특정 패키지 업데이트
flutter pub upgrade package_name

# 캐시 정리
flutter clean
flutter pub get

# 포맷팅
dart format lib/

# 린팅
flutter analyze

# 테스트 실행
flutter test

# 릴리스 빌드
flutter build apk          # Android APK
flutter build appbundle    # Android App Bundle
flutter build windows      # Windows 데스크톱
flutter build ios          # iOS (Mac에서만 가능)
```

## 🐛 문제 해결

### "flutter: 명령을 찾을 수 없음"
→ Flutter SDK 경로가 환경 변수에 없습니다. 위의 "환경 변수 설정"을 따르세요.

### `flutter doctor` 오류
```powershell
# Android 라이선스 동의
flutter doctor --android-licenses

# 특정 문제 자세히 보기
flutter doctor -v
```

### 의존성 충돌
```powershell
flutter clean
flutter pub get
flutter pub upgrade
```

## 📚 추가 자료

- 공식 문서: https://flutter.dev/docs
- 한글 문서: https://flutter-ko.dev
- 커뮤니티: https://stackoverflow.com/questions/tagged/flutter

---

**설치 완료 후 프로젝트 준비:**

1. 터미널에서 프로젝트 디렉토리로 이동
2. `flutter pub get` 실행하여 의존성 설치
3. `flutter run` 또는 IDE에서 프로젝트 실행

