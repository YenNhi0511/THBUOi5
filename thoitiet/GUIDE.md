# 📖 HƯỚNG DẪN CHI TIẾT - Ứng Dụng Thời Tiết (Tomorrow.io)

## 🎯 Mục Tiêu Dự Án

Xây dựng ứng dụng Flutter để hiển thị thông tin thời tiết hiện tại cho một thành phố do người dùng nhập, tích hợp API Tomorrow.io, quản lý trạng thái với StatefulWidget, và lưu trữ dữ liệu bằng SharedPreferences.

---

## 🏗️ Kiến Trúc Ứng Dụng

### Model Layer - `models/weather_data.dart`

```dart
class WeatherData {
  final String cityName;           // Tên thành phố & quốc gia
  final double temperature;         // Nhiệt độ (°C)
  final double feelsLike;          // Cảm giác như (°C)
  final int humidity;              // Độ ẩm (%)
  final String description;        // Mô tả (vd: "mây rải rác")
  final String main;               // Loại thời tiết
  final double windSpeed;          // Tốc độ gió (m/s)
  final int pressure;              // Áp suất (hPa)

  // Tạo từ JSON API response (WeatherAPI format)
  factory WeatherData.fromJson(Map<String, dynamic> json) { ... }
}
```

### Service Layer - `services/`

#### `weather_service.dart` - Gọi Tomorrow.io API

```dart
static Future<WeatherData> getWeatherByCity(String cityName)

// Bước 1: Geocoding - Convert city name -> coordinates
// API: https://geocoding-api.open-meteo.com/v1/search
// ?name=cityName&count=1&language=en&format=json

// Bước 2: Get Weather - Get weather from coordinates
// API Key: UfwkfEFgUeLwmGe6N8fQQGrvM8g0vwJS
// URL: https://api.tomorrow.io/v4/weather/realtime
// ?location=latitude,longitude&apikey=YOUR_KEY&units=metric

// Xử lý lỗi:
// - 200: Success
// - 401: Invalid API key
// - 429: Rate limit exceeded
// - Timeout: Connection timeout
// - ClientException: Network error
```

#### `preferences_service.dart` - Lưu dữ liệu

```dart
saveLastCity(String cityName)      // Lưu thành phố
getLastCity() -> String?           // Lấy thành phố
clearLastCity()                    // Xóa dữ liệu
```

### Widget Layer - `widgets/weather_info_card.dart`

- Card để hiển thị thông tin thời tiết
- Icon động theo loại thời tiết
- Layout với Row, Column, Icon, Text

### Screen Layer - `screens/weather_screen.dart`

**StatefulWidget** để:

- Quản lý state: `_currentCity`, `_weatherFuture`, `_cityController`
- TextField nhập tên thành phố
- ElevatedButton tìm kiếm
- FutureBuilder xử lý async data

---

## 🔑 Khái Niệm Chính

### 1. StatefulWidget

```dart
class WeatherScreen extends StatefulWidget {
  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  // State properties
  String? _currentCity;
  late Future<WeatherData> _weatherFuture;

  // Update UI
  setState(() {
    _currentCity = newCity;
    _weatherFuture = WeatherService.getWeatherByCity(newCity);
  });
}
```

### 2. FutureBuilder

```dart
FutureBuilder<WeatherData>(
  future: _weatherFuture,
  builder: (context, snapshot) {
    if (snapshot.connectionState == ConnectionState.waiting) {
      return CircularProgressIndicator();  // Loading
    } else if (snapshot.hasError) {
      return ErrorWidget();                // Error
    } else if (snapshot.hasData) {
      return WeatherInfoCard(...);         // Success
    } else {
      return EmptyState();                 // Empty
    }
  },
)
```

### 3. SharedPreferences

```dart
// Lưu dữ liệu
final prefs = await SharedPreferences.getInstance();
await prefs.setString('key', 'value');

// Lấy dữ liệu
String? value = prefs.getString('key');

// Xóa dữ liệu
await prefs.remove('key');
```

### 4. Try-Catch & Error Handling

```dart
try {
  final response = await http.get(Uri.parse(url)).timeout(Duration(seconds: 10));

  if (response.statusCode == 200) {
    return WeatherData.fromJson(json.decode(response.body));
  } else if (response.statusCode == 404) {
    throw Exception('City not found');
  }
} on http.ClientException catch (e) {
  throw Exception('Network error: ${e.message}');
} catch (e) {
  throw Exception('Error: $e');
}
```

### 5. SnackBar Notification

```dart
ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(
    content: Text('Error message'),
    backgroundColor: Colors.red,
    duration: Duration(seconds: 3),
  ),
);
```

---

## 📱 Flow Ứng Dụng

```
[App Start]
    ↓
[_loadLastCity()] → SharedPreferences.getLastCity()
    ↓
[_currentCity != null?]
    ├─ Yes → Tải thời tiết tự động
    └─ No  → Hiển thị placeholder
    ↓
[User Input City]
    ↓
[Button Pressed]
    ↓
[_searchWeather()]
    ├─ Validate input
    ├─ setState() update
    ├─ Call WeatherService.getWeatherByCity()
    └─ Save to SharedPreferences
    ↓
[FutureBuilder]
    ├─ Loading → Show spinner
    ├─ Error   → Show error message
    └─ Success → Show WeatherInfoCard
    ↓
[User See Data]
    └─ Temperature, Humidity, Wind, Pressure, etc.
```

---

## 🌐 WeatherAPI.com API

### Endpoint

```
GET https://api.tomorrow.io/v4/weather/realtime
GET https://geocoding-api.open-meteo.com/v1/search
```

### Query Parameters - Weather API

```
location  = "latitude,longitude"             # Vị trí (từ Geocoding API)
apikey    = "UfwkfEFgUeLwmGe6N8fQQGrvM8g0vwJS"  # API Key (Đã cấu hình)
units     = "metric"                         # Đơn vị Celsius
```

### Query Parameters - Geocoding API

```
name      = "Hanoi"                          # Tên thành phố
count     = "1"                              # Chỉ 1 kết quả
language  = "en"                             # Tiếng Anh
format    = "json"                           # Format JSON
```

### Response Example - Geocoding

```json
{
  "results": [
    {
      "name": "Hanoi",
      "country": "Vietnam",
      "latitude": 21.0285,
      "longitude": 105.8542
    }
  ]
}
```

### Response Example - Tomorrow.io Weather

```json
{
  "data": {
    "values": {
      "temperature": 28.5,
      "temperatureApparent": 30.2,
      "humidity": 75,
      "pressureSurfaceLevel": 1013,
      "windSpeed": 3.2,
      "weatherCode": 1100
    }
  }
}
```

### Error Responses

```
400 Bad Request    → Tham số không hợp lệ
401 Unauthorized   → API key không hợp lệ
429 Too Many Requests → Vượt quá giới hạn (500k calls/month)
```

---

## 🎨 UI Components

### TextField

```dart
TextField(
  controller: _cityController,
  decoration: InputDecoration(
    hintText: 'Nhập tên thành phố',
    prefixIcon: Icon(Icons.location_city),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
    suffixIcon: IconButton(...),
  ),
  onSubmitted: (_) => _searchWeather(),
)
```

### ElevatedButton

```dart
ElevatedButton.icon(
  onPressed: _searchWeather,
  icon: Icon(Icons.search),
  label: Text('Tìm Kiếm'),
  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.blue,
    foregroundColor: Colors.white,
  ),
)
```

### Card + FutureBuilder + ListView

```dart
Card(
  elevation: 8,
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
  child: Padding(
    padding: EdgeInsets.all(20),
    child: Column(...),
  ),
)
```

---

## 🔧 Dependencies

```yaml
dependencies:
  http:
    ^1.1.0
    # Purpose: Make HTTP GET requests to WeatherAPI.com
    # Usage: http.get(Uri.parse(url))

  shared_preferences:
    ^2.2.2
    # Purpose: Store & retrieve data persistently on device
    # Usage: SharedPreferences.getInstance()
```

---

## ⚙️ Cài Đặt API Key

### ✅ API Key Đã Cấu Hình

- **API Key:** `UfwkfEFgUeLwmGe6N8fQQGrvM8g0vwJS`
- **Provider:** Tomorrow.io
- **Dashboard:** https://app.tomorrow.io/home
- **Endpoints:**
  - Weather: https://api.tomorrow.io/v4/weather/realtime
  - Geocoding: https://geocoding-api.open-meteo.com/v1/search (miễn phí)
- **Free Plan:** 500,000 calls/month

### 📝 Cấu Hình Code

File: `lib/services/weather_service.dart`

```dart
static const String _apiKey = 'UfwkfEFgUeLwmGe6N8fQQGrvM8g0vwJS';
static const String _baseUrl = 'https://api.tomorrow.io/v4/weather/realtime';
```

**Status:** ✅ Đã cấu hình sẵn

---

## 🐛 Troubleshooting

### Issue: "API key not valid"

**Solution:** API key đã được cấu hình sẵn, chỉ cần chạy ứng dụng

### Issue: "City not found"

**Solution:** Thành phố tên tiếng Anh:

- ❌ "Hà Nội" → ✅ "Hanoi"
- ❌ "Sài Gòn" → ✅ "Ho Chi Minh"

### Issue: "Timeout" hoặc "Rate limit exceeded"

**Solution:**

1. Check internet connection
2. Tomorrow.io server down?
3. Timeout mặc định 10s (có thể tăng)
4. Free plan limit: 500k calls/month

### Issue: "SharedPreferences not persisting"

**Solution:**

1. Run: `flutter clean`
2. Run: `flutter run`
3. Kiểm tra platform-specific setup

---

## 📊 Code Structure

```
weather_service.dart
├── getWeatherByCity(cityName)
│   ├── Build URL with WeatherAPI format
│   ├── http.get() with timeout
│   ├── Check statusCode
│   ├── Parse JSON (WeatherAPI format)
│   └── Return WeatherData | throw Exception

weather_screen.dart
├── initState()
│   └── _loadLastCity()
│
├── _searchWeather()
│   ├── Validate input
│   ├── setState()
│   ├── Call WeatherService
│   └── Save to SharedPreferences
│
└── build()
    └── FutureBuilder
        ├── Loading state
        ├── Error state
        ├── Success state
        └── Empty state
```

---

## 🎓 Học Được Gì

1. **API Integration** - Gọi REST API từ Flutter
2. **JSON Parsing** - Parse JSON response từ WeatherAPI
3. **StatefulWidget** - Quản lý state trong Flutter
4. **FutureBuilder** - Handle async operations
5. **Error Handling** - Try-catch và error state
6. **Data Persistence** - SharedPreferences storage
7. **UI/UX Design** - Cards, TextFields, Buttons, Icons
8. **Responsive Design** - SingleChildScrollView, Column, Row

---

## 🚀 Mở Rộng

Có thể thêm:

- 📍 GPS location để tự động lấy vị trí
- 📅 7-day forecast từ WeatherAPI
- ⭐ Favorite cities
- 🎨 Dark theme
- 🔔 Weather notifications
- 📊 Charts & graphs
- 🌍 Multiple languages

---

**Made with ❤️ using Flutter**

**Updated:** November 4, 2025

**API Provider:** Tomorrow.io v4.0
