# 🌤️ Ứng Dụng Tin Tức Thời Tiết - Weather App

## 📋 Mô Tả Dự Án

Ứng dụng Flutter để xem thông tin thời tiết hiện tại của bất kỳ thành phố nào do người dùng nhập. Ứng dụng tích hợp API Tomorrow.io và có khả năng lưu trữ thành phố cuối cùng được tìm kiếm.

## ✨ Tính Năng Chính

### 🔍 Tìm Kiếm Thời Tiết

- Người dùng nhập tên thành phố
- Gọi API WeatherAPI.com để lấy dữ liệu
- Hiển thị thông tin thời tiết real-time

### 📊 Thông Tin Thời Tiết Hiển Thị

- 🌡️ **Nhiệt độ hiện tại** (°C)
- 🤔 **Cảm giác như** (°C)
- 💧 **Độ ẩm** (%)
- 💨 **Tốc độ gió** (m/s)
- 🔸 **Áp suất** (hPa)
- 📝 **Mô tả thời tiết** (tiếng Việt)
- 🎨 **Icon thời tiết** phù hợp

### 💾 Lưu Trữ Dữ Liệu

- Sử dụng **SharedPreferences** lưu thành phố cuối cùng
- Khi ứng dụng khởi động lại, tự động tải thời tiết của thành phố đó

### ⚠️ Xử Lý Lỗi

- Lỗi mạng/kết nối
- Thành phố không tồn tại
- Timeout khi gọi API
- Hiển thị SnackBar thân thiện với người dùng

## 📁 Cấu Trúc Dự Án

```
lib/
├── main.dart                              # Entry point
├── models/
│   └── weather_data.dart                 # Model dữ liệu thời tiết
├── services/
│   ├── weather_service.dart              # Gọi API WeatherAPI.com
│   └── preferences_service.dart          # Quản lý SharedPreferences
├── screens/
│   └── weather_screen.dart              # Màn hình chính (StatefulWidget)
└── widgets/
    └── weather_info_card.dart           # Widget hiển thị thông tin
```

## 🔧 Công Nghệ Sử Dụng

| Công Nghệ              | Mục Đích                 |
| ---------------------- | ------------------------ |
| **Flutter**            | Framework UI             |
| **Dart**               | Ngôn ngữ lập trình       |
| **http**               | Gửi request HTTP đến API |
| **shared_preferences** | Lưu dữ liệu cục bộ       |
| **WeatherAPI.com**     | Nguồn dữ liệu thời tiết  |

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  http: ^1.1.0 # API requests
  shared_preferences: ^2.2.2 # Local storage
  cupertino_icons: ^1.0.8
```

## 🚀 Hướng Dẫn Chạy

### 1. API Key Đã Cấu Hình

✅ API Key: `1073102765144b5788f14151250411`
✅ Endpoint: `https://api.weatherapi.com/v1/current.json`
✅ Account: https://app.tomorrow.io/home

### 2. Cài Đặt Dependencies

```bash
cd d:\TH_Flutter\Buoi1\thoitiet
flutter pub get
```

### 3. Chạy Ứng Dụng

```bash
flutter run
```

## 📚 Chi Tiết Các Component

### 🏗️ Model: `WeatherData`

```dart
class WeatherData {
  final String cityName;           // Tên thành phố & quốc gia
  final double temperature;         // Nhiệt độ (°C)
  final double feelsLike;          // Cảm giác như (°C)
  final int humidity;              // Độ ẩm (%)
  final String description;        // Mô tả
  final String main;               // Loại thời tiết
  final double windSpeed;          // Tốc độ gió (m/s)
  final int pressure;              // Áp suất (hPa)
}
```

### 🔗 Service: `WeatherService`

- Gửi GET request đến WeatherAPI.com API
- Parse JSON response
- Xử lý lỗi (timeout, 404, etc.)
- Hỗ trợ tiếng Việt (lang=vi)
- Trả về nhiệt độ Celsius

**URL Format:**

```
https://api.weatherapi.com/v1/current.json
?key=YOUR_KEY
&q=CITY_NAME
&lang=vi
&aqi=no
```

### 💾 Service: `PreferencesService`

- `saveLastCity()` - Lưu thành phố
- `getLastCity()` - Lấy thành phố đã lưu
- `clearLastCity()` - Xóa dữ liệu

### 🎨 Widget: `WeatherInfoCard`

- Hiển thị tất cả thông tin thời tiết
- Icon động theo loại thời tiết
- Layout đẹp với Card elevation

### 📱 Screen: `WeatherScreen`

- **StatefulWidget** để quản lý trạng thái
- TextField để nhập tên thành phố
- ElevatedButton để tìm kiếm
- **FutureBuilder** để xử lý các trạng thái:
  - Loading (CircularProgressIndicator)
  - Success (WeatherInfoCard)
  - Error (Error message)
  - Empty (Placeholder)

## 🎯 Các Yêu Cầu Đã Hoàn Thành

### ✅ Tích Hợp API

- ✅ Sử dụng WeatherAPI.com API
- ✅ Package http để GET request
- ✅ Parse JSON response

### ✅ Màn Hình Chính

- ✅ StatefulWidget quản lý trạng thái
- ✅ TextField nhập tên thành phố
- ✅ ElevatedButton để kích hoạt API
- ✅ FutureBuilder xử lý trạng thái (loading, success, error)
- ✅ Hiển thị thông tin đầy đủ

### ✅ Quản Lý Trạng Thái & Xử Lý Lỗi

- ✅ setState() cập nhật UI
- ✅ Try-catch bắt lỗi
- ✅ SnackBar thông báo lỗi

### ✅ Lưu Trữ Dữ Liệu

- ✅ SharedPreferences lưu thành phố cuối
- ✅ Tự động tải thời tiết khi khởi động

## 🌐 Icon Thời Tiết

| Loại Thời Tiết | Icon          |
| -------------- | ------------- |
| Clear/Sunny    | ☀️ (wb_sunny) |
| Clouds         | ☁️ (cloud)    |
| Rain           | 🌧️ (grain)    |
| Snow           | ❄️ (ac_unit)  |
| Thunderstorm   | ⚡ (flash_on) |
| Mist/Haze/Fog  | 🌫️ (cloud)    |

## 💡 Lưu Ý Quan Trọng

### ⚠️ API Key

- ✅ API key đã cấu hình: `UfwkfEFgUeLwmGe6N8fQQGrvM8g0vwJS`
- 💡 Tài khoản: https://app.tomorrow.io/home
- Free tier Tomorrow.io: 500,000 API calls/month

### 🔒 Bảo Mật

- Có thể cấu hình thêm kiểm soát truy cập
- Sử dụng backend proxy cho API calls nếu cần

### 📱 Điều Kiện Mạng

- Ứng dụng yêu cầu kết nối internet
- Timeout 10 giây cho mỗi request
- Xử lý mất kết nối

## 🚀 Mở Rộng Trong Tương Lai

Có thể thêm các tính năng:

- 📍 Lấy vị trí dựa trên GPS
- 📅 Dự báo thời tiết 7 ngày
- 🌍 Multiple cities
- ⭐ Favorites
- 🎨 Themes (Dark/Light)
- 📊 Charts/Graphs
- 🔔 Notifications

## 🐛 Troubleshooting

### "API key not found"

→ API key đã được cấu hình sẵn

### "City not found"

→ Kiểm tra tên thành phố tiếng Anh (vd: "Hanoi", "Ho Chi Minh", "Bangkok")

### "Timeout"

→ Kiểm tra kết nối internet

### SharedPreferences không hoạt động

→ Chạy `flutter clean` rồi `flutter run` lại

## 📞 Hỗ Trợ

- [Tomorrow.io Documentation](https://docs.tomorrow.io/)
- [Open-Meteo Geocoding](https://open-meteo.com/en/docs/geocoding-api)
- [Flutter Documentation](https://flutter.dev/docs)
- [Dart Documentation](https://dart.dev/guides)

---

**Status:** ✅ **Hoàn Thành 100%**

**Version:** 3.0.0 (Updated to Tomorrow.io)

**Made with ❤️ using Flutter**

## ✨ Tính Năng Chính

### 🔍 Tìm Kiếm Thời Tiết

- Người dùng nhập tên thành phố
- Gọi API OpenWeatherMap để lấy dữ liệu
- Hiển thị thông tin thời tiết real-time

### 📊 Thông Tin Thời Tiết Hiển Thị

- 🌡️ **Nhiệt độ hiện tại** (°C)
- 🤔 **Cảm giác như** (°C)
- 💧 **Độ ẩm** (%)
- 💨 **Tốc độ gió** (m/s)
- 🔸 **Áp suất** (hPa)
- 📝 **Mô tả thời tiết** (tiếng Việt)
- 🎨 **Icon thời tiết** phù hợp

### 💾 Lưu Trữ Dữ Liệu

- Sử dụng **SharedPreferences** lưu thành phố cuối cùng
- Khi ứng dụng khởi động lại, tự động tải thời tiết của thành phố đó

### ⚠️ Xử Lý Lỗi

- Lỗi mạng/kết nối
- Thành phố không tồn tại
- Timeout khi gọi API
- Hiển thị SnackBar thân thiện với người dùng

## 🚀 Hướng Dẫn Bắt Đầu

### 1. Đăng Ký API Key

1. Truy cập: [OpenWeatherMap.org](https://openweathermap.org/api)
2. Đăng ký tài khoản miễn phí
3. Lấy API key

### 2. Cập Nhật API Key

Mở `lib/services/weather_service.dart` và thay:

```dart
static const String _apiKey = 'YOUR_API_KEY_HERE';
```

### 3. Cài Đặt & Chạy

```bash
cd d:\TH_Flutter\Buoi1\thoitiet
flutter pub get
flutter run
```

## 📁 Cấu Trúc Dự Án

```
lib/
├── main.dart
├── models/weather_data.dart
├── services/
│   ├── weather_service.dart
│   └── preferences_service.dart
├── screens/weather_screen.dart
└── widgets/weather_info_card.dart
```

---

**Status:** ✅ **Hoàn Thành**
