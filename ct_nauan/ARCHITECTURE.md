# Bộ Sưu Tập Công Thức Nấu Ăn - Recipe Collection App

## Mô Tả Dự Án

Ứng dụng Flutter hiển thị danh sách công thức nấu ăn truyền thống Việt Nam. Người dùng có thể xem danh sách các công thức và xem chi tiết từng công thức bao gồm nguyên liệu và hướng dẫn từng bước.

## Cấu Trúc Dự Án

```
lib/
├── main.dart                          # Entry point của ứng dụng
├── models/
│   ├── recipe.dart                   # Model lớp Recipe
│   └── recipe_data.dart             # Dữ liệu công thức mẫu
├── screens/
│   └── recipe_detail_screen.dart    # Màn hình chi tiết công thức
└── widgets/
    └── recipe_card.dart             # Widget Card cho mỗi công thức
```

## Các Thành Phần Chính

### 1. Model - `Recipe` Class

```dart
class Recipe {
  final String id;
  final String name;                 // Tên công thức
  final String description;          // Mô tả ngắn
  final String image;               // URL hình ảnh
  final List<String> ingredients;   // Danh sách nguyên liệu
  final List<String> steps;         // Các bước thực hiện
}
```

### 2. Dữ Liệu - `recipe_data.dart`

- Chứa danh sách tĩnh 5 công thức nấu ăn Việt Nam:
  - Phở Bò
  - Gỏi Cuốn
  - Cơm Rang Dứa
  - Bánh Chưng
  - Chè Ba Màu

### 3. Màn Hình Chính - `RecipeListScreen`

**Tính năng:**

- Sử dụng `Scaffold` với `AppBar` hiển thị tiêu đề "Công thức Nấu ăn"
- Dùng `ListView.builder` để hiển thị danh sách công thức
- Mỗi mục là một `RecipeCard` widget

**Styling:**

- AppBar màu cam sâu (deepOrange)
- Hiển thị 5 công thức trong danh sách

### 4. RecipeCard Widget - `recipe_card.dart`

**Tính năng:**

- Hiển thị hình ảnh công thức
- Tên, mô tả ngắn của công thức
- Số lượng nguyên liệu và bước thực hiện
- Sử dụng `InkWell` để tương tác
- Khi nhấn vào, điều hướng đến màn hình chi tiết

**Styling:**

- Card với hình ảnh tròp góc
- Bố cục cột với Text Widget
- Icon cho nguyên liệu và bước thực hiện

### 5. Màn Hình Chi Tiết - `RecipeDetailScreen`

**Tính năng:**

- Hiển thị hình ảnh lớn của công thức
- Tiêu đề công thức
- Danh sách nguyên liệu chi tiết:
  - Mỗi nguyên liệu có dấu chấm cam
  - Bố cục hàng ngang
- Các bước thực hiện chi tiết:
  - Mỗi bước có số thứ tự trong hình tròn cam
  - Bố cục hàng cột
- Sử dụng `SingleChildScrollView` để cuộn nội dung dài
- AppBar tự động có nút "Quay lại" (Back)

**Styling:**

- AppBar màu cam sâu
- Nền nguyên liệu màu cam nhạt
- Typography: tiêu đề 28px, nội dung 15px

## Điều Hướng (Navigation)

- **Màn hình chính** → **Màn hình chi tiết**: Sử dụng `Navigator.push()` khi người dùng nhấn vào một công thức
- **Truyền dữ liệu**: Đối tượng `Recipe` được truyền qua constructor của `RecipeDetailScreen`

## Cách Chạy Ứng Dụng

### Yêu Cầu

- Flutter SDK
- Dart SDK
- Emulator hoặc thiết bị vật lý

### Các Bước

1. Clone hoặc mở project
2. Chạy lệnh:
   ```bash
   flutter pub get
   ```
3. Chạy ứng dụng:
   ```bash
   flutter run
   ```
4. Chọn thiết bị để chạy (emulator hoặc thiết bị vật lý)

## Tính Năng Có Thể Mở Rộng Trong Tương Lai

- Thêm tính năng yêu thích (Favorite)
- Tìm kiếm công thức
- Lọc theo loại công thức
- Chia sẻ công thức
- Lưu công thức yêu thích vào cơ sở dữ liệu
- Thêm hình ảnh thực từ thư viện ảnh
- Ratings và bình luận từ người dùng

## Technologies Được Sử Dụng

- **Framework**: Flutter
- **Language**: Dart
- **UI Components**: Scaffold, AppBar, ListView, Card, Column, Row, etc.
- **Navigation**: Navigator
- **State Management**: StatelessWidget (Có thể nâng cấp lên State Management như Provider, Riverpod, etc.)

## Author

Student Project - Flutter Course
