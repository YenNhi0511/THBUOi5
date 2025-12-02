# 🧪 Testing Documentation - Ứng Dụng Thời Tiết

## 📋 Tổng quan

Dự án này bao gồm **Unit Tests**, **Widget Tests** để đảm bảo chất lượng code và tính ổn định của ứng dụng.

## 🏗️ Cấu trúc Test

```
test/
├── models/
│   └── weather_data_test.dart        # Unit tests cho WeatherData model
├── providers/
│   └── weather_provider_test.dart    # Unit tests cho WeatherProvider
└── widgets/
    └── weather_screen_test.dart      # Widget tests cho WeatherScreen
```

## 🎯 Test Coverage

### 1. Unit Tests - WeatherData Model (`models/weather_data_test.dart`)

**Mục đích**: Kiểm tra logic nghiệp vụ của model WeatherData

**Test cases**:

- ✅ Tạo WeatherData từ JSON đúng định dạng
- ✅ Xử lý dữ liệu thiếu (missing values)
- ✅ Tạo WeatherData với các thuộc tính chính xác
- ✅ Chuyển đổi nhiệt độ đúng kiểu dữ liệu

**Chạy test**:

```bash
flutter test test/models/weather_data_test.dart
```

### 2. Unit Tests - WeatherProvider (`providers/weather_provider_test.dart`)

**Mục đích**: Kiểm tra state management với Provider pattern

**Test cases**:

- ✅ Trạng thái khởi tạo đúng (initial state)
- ✅ Parse error messages chính xác
- ✅ Clear data reset toàn bộ state
- ✅ Loading state khi fetch weather
- ✅ Error handling với các trường hợp khác nhau
- ✅ WeatherState enum có đủ 4 giá trị

**Chạy test**:

```bash
flutter test test/providers/weather_provider_test.dart
```

### 3. Widget Tests - WeatherScreen (`widgets/weather_screen_test.dart`)

**Mục đích**: Kiểm tra UI components và user interactions

**Test cases**:

- ✅ Hiển thị title app bar
- ✅ Hiển thị search bar với TextField
- ✅ Hiển thị placeholder khi chưa có data
- ✅ Cho phép nhập text vào search field
- ✅ Hiển thị loading indicator khi đang tải
- ✅ Hiển thị error state khi có lỗi
- ✅ Nút search trigger search action
- ✅ Nút clear xóa text field
- ✅ Nút refresh xuất hiện khi có data

**Chạy test**:

```bash
flutter test test/widgets/weather_screen_test.dart
```

## 🚀 Chạy tất cả tests

### Chạy toàn bộ test suite:

```bash
cd thoitiet
flutter test
```

### Chạy test với verbose output:

```bash
flutter test --verbose
```

### Chạy test với coverage report:

```bash
flutter test --coverage
```

### Xem coverage report (cần lcov):

```bash
# Install lcov (Windows với Chocolatey)
choco install lcov

# Generate HTML report
genhtml coverage/lcov.info -o coverage/html

# Mở report
start coverage/html/index.html
```

## 📊 Test Results

### ✅ Kết quả mong đợi:

```
00:02 +12: All tests passed!
```

### ❌ Nếu test fail:

1. **Kiểm tra import statements**
2. **Đảm bảo dependencies được cài đặt**: `flutter pub get`
3. **Xem chi tiết lỗi**: `flutter test --verbose`
4. **Debug cụ thể test**: `flutter test test/path/to/test_file.dart`

## 🔧 Công cụ Testing sử dụng

- **flutter_test**: Framework testing chính thức của Flutter
- **provider**: State management (cần mock trong tests)
- **Matchers**:
  - `expect()`: Kiểm tra kết quả
  - `findsOneWidget`, `findsNothing`: Widget matchers
  - `isA<Type>()`: Type checking
  - `contains()`: String/List checking

## 📝 Best Practices

### Unit Tests:

- ✅ Test từng function riêng biệt
- ✅ Test edge cases (empty, null, invalid)
- ✅ Test error handling
- ✅ Sử dụng `setUp()` và `tearDown()`

### Widget Tests:

- ✅ Test UI components render đúng
- ✅ Test user interactions (tap, input, scroll)
- ✅ Test state changes
- ✅ Sử dụng `pumpWidget()`, `pump()`, `pumpAndSettle()`

### Test Structure:

```dart
group('Feature Tests', () {
  setUp(() {
    // Khởi tạo trước mỗi test
  });

  test('should do something', () {
    // Arrange: Chuẩn bị data
    // Act: Thực hiện action
    // Assert: Kiểm tra kết quả
  });
});
```

## 🎓 Học thêm về Testing

- [Flutter Testing Documentation](https://docs.flutter.dev/testing)
- [Unit Testing Best Practices](https://docs.flutter.dev/cookbook/testing/unit/introduction)
- [Widget Testing Guide](https://docs.flutter.dev/cookbook/testing/widget/introduction)
- [Provider Testing](https://pub.dev/packages/provider#testing)

## 🐛 Troubleshooting

### Lỗi: "Unused import"

- Đảm bảo import được sử dụng trong code
- Xóa unused imports: `dart fix --apply`

### Lỗi: "No tests found"

- Kiểm tra file path
- Đảm bảo file có extension `_test.dart`
- Kiểm tra `main()` function tồn tại

### Lỗi: "Provider not found"

- Đảm bảo wrap widget với Provider trong test
- Sử dụng `ChangeNotifierProvider.value()`

## ✨ Tính năng đã test

### ✅ Tích hợp API:

- HTTP requests với timeout handling
- Error handling (network, 404, 401, 429)
- JSON parsing

### ✅ State Management:

- Provider pattern implementation
- Loading, loaded, error states
- Data persistence với SharedPreferences

### ✅ UI Components:

- TextField với validation
- Search và Clear buttons
- Loading indicators
- Error dialogs
- Refresh functionality

### ✅ Error Handling:

- SnackBar cho lỗi nhỏ
- AlertDialog cho lỗi quan trọng
- User-friendly error messages
- Try-catch blocks

## 📈 Mục tiêu Coverage

- **Unit Tests**: 80%+
- **Widget Tests**: 70%+
- **Overall**: 75%+

---

**Lưu ý**: Tests này cover các tính năng chính theo yêu cầu dự án:

- ✅ Tích hợp API với OpenWeatherMap/Tomorrow.io
- ✅ StatefulWidget + Provider
- ✅ TextField + ElevatedButton
- ✅ FutureBuilder pattern (qua Provider)
- ✅ Try-catch error handling
- ✅ SnackBar + AlertDialog
- ✅ SharedPreferences storage
