# 📖 Hướng Dẫn Sử Dụng & Tham Khảo

## Cấu Trúc Ứng Dụng

### 1️⃣ Entry Point: `main.dart`

```dart
// Khởi chạy ứng dụng
void main() {
  runApp(const MyApp());
}

// MyApp: Cấu hình theme, title
class MyApp extends StatelessWidget {
  // colorScheme: Màu cam sâu (deepOrange)
  // useMaterial3: true
}

// RecipeListScreen: Hiển thị danh sách công thức
class RecipeListScreen extends StatelessWidget {
  // ListView.builder: Xây dựng danh sách từ recipes
  // RecipeCard: Widget cho mỗi mục
}
```

### 2️⃣ Model: `models/recipe.dart`

```dart
class Recipe {
  String id;           // Mã định danh
  String name;         // Tên công thức
  String description;  // Mô tả
  String image;        // URL hình ảnh
  List<String> ingredients;  // Nguyên liệu
  List<String> steps;  // Các bước
}
```

### 3️⃣ Dữ Liệu: `models/recipe_data.dart`

```dart
// Danh sách tĩnh gồm 5 công thức
List<Recipe> recipes = [
  Recipe(...),  // Phở Bò
  Recipe(...),  // Gỏi Cuốn
  // ... v.v
];
```

### 4️⃣ Widget: `widgets/recipe_card.dart`

```dart
class RecipeCard extends StatelessWidget {
  // Hiển thị:
  // - Hình ảnh công thức (150px)
  // - Tên & mô tả
  // - Số nguyên liệu & bước
  // - Nhấp vào → navigate đến chi tiết
}
```

### 5️⃣ Screen Chi Tiết: `screens/recipe_detail_screen.dart`

```dart
class RecipeDetailScreen extends StatelessWidget {
  // Hiển thị:
  // - Hình ảnh lớn (250px)
  // - Tiêu đề & mô tả
  // - Danh sách nguyên liệu
  // - Các bước thực hiện
  // - Cuộn nếu nội dung dài
}
```

## Navigation Flow

```
MyApp (Theme & Setup)
  ↓
RecipeListScreen (Danh sách)
  ↓ (onTap RecipeCard)
RecipeDetailScreen (Chi tiết)
  ↓ (Nhấp Back)
RecipeListScreen
```

## Màu Sắc Được Sử Dụng

- **Chính**: `Colors.deepOrange` - Cam sâu
- **Phụ**: `Colors.white` - Trắng
- **Nền**: `Colors.grey[300]` - Xám nhạt
- **Nền nguyên liệu**: `Colors.orange[50]` - Cam rất nhạt

## Icons Được Sử Dụng

- `Icons.restaurant` - Nguyên liệu
- `Icons.list` - Bước thực hiện
- `Icons.image_not_supported` - Lỗi tải hình ảnh

## Hình Ảnh Mẫu

Sử dụng placeholder images từ `https://via.placeholder.com/`

- Format: `https://via.placeholder.com/{width}x{height}?text={text}`
- Ví dụ: `https://via.placeholder.com/300x200?text=Phở+Bò`

## Các Widget Chính Được Sử Dụng

| Widget                  | Chức Năng                |
| ----------------------- | ------------------------ |
| `Scaffold`              | Khung màn hình cơ bản    |
| `AppBar`                | Thanh tiêu đề trên cùng  |
| `ListView.builder`      | Danh sách động           |
| `Card`                  | Container với shadow     |
| `InkWell`               | Tương tác nhấp           |
| `Column`                | Sắp xếp theo chiều dọc   |
| `Row`                   | Sắp xếp theo chiều ngang |
| `Padding`               | Thêm khoảng trắng        |
| `SingleChildScrollView` | Cuộn nội dung            |
| `ClipRRect`             | Góc tròn cho hình ảnh    |
| `Image.network`         | Tải hình ảnh từ URL      |
| `Text`                  | Hiển thị văn bản         |
| `Icon`                  | Hiển thị icon            |

## Styling & Layout

### RecipeCard

- Margin: 12 ngang, 8 dọc
- Hình ảnh: 150px cao, fit: cover
- Padding: 12px tất cả
- Border radius: 4px góc trên

### RecipeDetailScreen

- Hình ảnh: 250px cao
- Padding: 16px
- Title: 28px, bold, deepOrange
- Body text: 15-16px
- Description: 16px, grey[700]

## Cách Mở Rộng Dự Án

### Thêm Công Thức Mới

Trong `recipe_data.dart`:

```dart
Recipe(
  id: 'new_id',
  name: 'Tên công thức',
  description: 'Mô tả',
  image: 'URL hình ảnh',
  ingredients: ['nguyên liệu 1', 'nguyên liệu 2'],
  steps: ['bước 1', 'bước 2'],
)
```

### Thêm Tính Năng Yêu Thích

1. Thêm boolean `isFavorite` vào class Recipe
2. Thêm icon trái tim vào RecipeCard
3. Sử dụng `setState()` để cập nhật

### Thêm Tìm Kiếm

1. Thêm `TextField` trong AppBar
2. Filter danh sách recipes theo input
3. Update ListView với danh sách lọc

### Thêm Sorting

1. Tạo dropdown/button cho tùy chọn sắp xếp
2. Sort recipes list
3. Rebuild ListView

## Debug Tips

1. Sử dụng `print()` để debug
2. Kiểm tra console (Flutter DevTools)
3. Sử dụng breakpoints trong IDE
4. Kiểm tra "Run" → "Open DevTools" trong IDE

## Performance Tips

1. Sử dụng `const` widget nếu có thể
2. Sử dụng `RepaintBoundary` cho widget phức tạp
3. Tránh rebuild không cần thiết
4. Sử dụng `ListView` thay vì `Column` cho danh sách dài

## Testing

Chạy test:

```bash
flutter test
```

## Build Release

```bash
flutter build apk       # Android
flutter build ios       # iOS
flutter build web       # Web
```

---

**Mẹo**: Nhấn `r` trong terminal để hot reload, `R` để hot restart!
