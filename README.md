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

## 실행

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
