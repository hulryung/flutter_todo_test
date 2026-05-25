# flutter_todo_test

Flutter로 만든 최소 기능 TODO 데스크톱 앱 (macOS 타겟). Flutter 학습 및 환경 검증용 테스트 프로젝트.

## 기능

- 할 일 추가 (텍스트 입력 후 Enter 또는 "추가" 버튼)
- 체크박스로 완료 토글 (완료 항목은 취소선 처리)
- X 버튼으로 항목 삭제
- 앱바에 남은 항목 개수 표시
- 메모리 저장 (앱 종료 시 데이터 사라짐 — 테스트용)

## 요구 사항

- macOS (Apple Silicon 또는 Intel)
- [Xcode](https://apps.apple.com/kr/app/xcode/id497799835) (App Store에서 설치) — macOS 빌드에 필요
- [Homebrew](https://brew.sh/)
- Flutter 3.44.0 이상 (Dart 포함)

## 개발 환경 구성

### 1) Flutter 설치

```bash
brew install --cask flutter
```

설치 확인:

```bash
flutter --version
```

### 2) macOS 데스크톱 타겟 활성화

```bash
flutter config --enable-macos-desktop
```

### 3) Xcode 라이선스 동의 및 환경 점검

```bash
sudo xcodebuild -license accept
flutter doctor
```

`flutter doctor` 결과에서 다음 항목이 ✓ 표시여야 합니다:

- Flutter
- Xcode - develop for iOS and macOS

### 4) 의존성 설치

```bash
cd flutter_todo_test
flutter pub get
```

## 실행 (macOS 데스크톱)

### 개발 모드 (Hot Reload)

```bash
flutter run -d macos
```

실행 중 `r` 키로 hot reload, `R` 키로 hot restart, `q` 키로 종료.

### 빌드된 앱 실행

디버그 빌드:

```bash
flutter build macos --debug
open build/macos/Build/Products/Debug/flutter_todo_test.app
```

릴리즈 빌드:

```bash
flutter build macos --release
open build/macos/Build/Products/Release/flutter_todo_test.app
```

## 실행 (iOS 시뮬레이터)

### 사전 준비 (최초 1회)

#### 1) CocoaPods 설치

```bash
brew install cocoapods
```

#### 2) iOS Simulator 런타임 다운로드

Xcode 15 이후 버전은 시뮬레이터 런타임이 기본 포함되지 않아 별도 다운로드가 필요합니다 (수 GB).

```bash
xcodebuild -downloadPlatform iOS
```

> 권한 문제로 실패하면 Xcode를 직접 열어 **Settings > Components**에서 원하는 iOS 버전을 받아도 됩니다.

#### 3) iOS 플랫폼 폴더가 없으면 추가

이 저장소에는 이미 포함되어 있지만, 새로 클론한 환경에 폴더가 없다면:

```bash
flutter create --platforms=ios .
flutter pub get
```

#### 4) 환경 점검

```bash
flutter doctor
```

다음 항목이 모두 ✓여야 합니다:

- Flutter
- Xcode - develop for iOS and macOS
  - CocoaPods 설치 확인
  - Simulator runtime 확인

### 시뮬레이터 부팅

사용 가능한 시뮬레이터 목록:

```bash
xcrun simctl list devices available | grep -iE "iphone|ipad"
```

원하는 기기 부팅 (예: iPhone 17 Pro):

```bash
open -a Simulator
xcrun simctl boot "iPhone 17 Pro"
```

> 이미 부팅된 시뮬레이터는 `xcrun simctl list devices booted`로 확인.

### 앱 실행

```bash
flutter run -d "iPhone 17 Pro"
```

또는 디바이스 ID로:

```bash
flutter devices                          # 디바이스 ID 확인
flutter run -d 3BE9B987-4A98-42ED-...    # 해당 ID로 실행
```

첫 빌드는 CocoaPods 설치 + Xcode 빌드로 3~10분 소요됩니다. 이후 재실행은 5초 내외.

### 자주 마주치는 문제

| 증상 | 해결 |
|---|---|
| `flutter devices`에 시뮬레이터가 안 보임 | 시뮬레이터를 먼저 부팅 (`xcrun simctl boot ...`) |
| `Lost connection to device` 후 `flutter run` 종료 | 시뮬레이터 창이 닫혔거나 셧다운된 상태. 다시 부팅 후 `flutter run` |
| CocoaPods 관련 빌드 오류 | `cd ios && pod install --repo-update && cd ..` 후 재시도 |
| `Unable to get list of installed Simulator runtimes` | `xcodebuild -downloadPlatform iOS` 로 런타임 다운로드 |
| Xcode 라이선스 미동의 | `sudo xcodebuild -license accept` |

### 시뮬레이터 종료

`flutter run` 실행 중인 터미널에서 `q` 입력하거나, 백그라운드라면:

```bash
pkill -f "flutter run"
xcrun simctl shutdown "iPhone 17 Pro"     # 시뮬레이터까지 종료할 경우
```

## 테스트 / 정적 분석

```bash
flutter analyze
flutter test
```

## 프로젝트 구조

```
flutter_todo_test/
├── lib/
│   └── main.dart           # 앱 진입점 + 모든 위젯
├── macos/                  # macOS 네이티브 래퍼 (Xcode 프로젝트)
├── test/
│   └── widget_test.dart    # 위젯 테스트
├── pubspec.yaml            # 의존성 및 메타데이터
└── analysis_options.yaml   # 린트 규칙
```

## 라이선스

테스트 프로젝트. 자유롭게 사용 가능.
