# 📋 Hướng Dẫn Hoàn Thành Dự Án Bộ Sưu Tập Công Thức Nấu Ăn

## ✅ Những Gì Đã Hoàn Thành

### 1. **Model - `recipe.dart`**

- Định nghĩa class `Recipe` với các thuộc tính:
  - `id`: Mã định danh
  - `name`: Tên công thức
  - `description`: Mô tả ngắn
  - `image`: URL hình ảnh
  - `ingredients`: Danh sách nguyên liệu
  - `steps`: Các bước thực hiện

### 2. **Dữ Liệu - `recipe_data.dart`**

- Tạo danh sách tĩnh gồm 5 công thức Việt Nam:
  - ✓ Phở Bò
  - ✓ Gỏi Cuốn
  - ✓ Cơm Rang Dứa
  - ✓ Bánh Chưng
  - ✓ Chè Ba Màu
- Mỗi công thức có đầy đủ nguyên liệu và hướng dẫn

### 3. **Widget RecipeCard - `recipe_card.dart`**

- ✓ Hiển thị hình ảnh công thức (150px cao)
- ✓ Tên công thức, mô tả
- ✓ Hiển thị số lượng nguyên liệu và bước
- ✓ Sử dụng `InkWell` để xử lý nhấp chuột
- ✓ Điều hướng đến chi tiết khi nhấp
- ✓ Xử lý lỗi hình ảnh nếu URL không tải được

### 4. **Màn Hình Chính - `main.dart`**

**RecipeListScreen:**

- ✓ Sử dụng `Scaffold` với khung toàn màn hình
- ✓ `AppBar` hiển thị tiêu đề "Công thức Nấu ăn"
- ✓ Màu sắc: AppBar cam sâu (deepOrange)
- ✓ Sử dụng `ListView.builder` hiển thị danh sách
- ✓ Mỗi mục là một `RecipeCard` widget

### 5. **Màn Hình Chi Tiết - `recipe_detail_screen.dart`**

**RecipeDetailScreen:**

- ✓ `AppBar` với tiêu đề công thức + nút Quay lại (tự động)
- ✓ Hình ảnh lớn (250px cao)
- ✓ Tiêu đề công thức (28px, màu cam)
- ✓ Mô tả công thức
- ✓ **Phần Nguyên Liệu:**
  - Danh sách đầy đủ tất cả nguyên liệu
  - Dấu chấm cam trước mỗi mục
  - Nền màu cam nhạt
- ✓ **Phần Các Bước Thực Hiện:**
  - Số thứ tự trong hình tròn cam
  - Mô tả chi tiết cho mỗi bước
  - Bố cục rõ ràng, dễ đọc
- ✓ Sử dụng `SingleChildScrollView` để cuộn nội dung dài

### 6. **Navigation & Data Transfer**

- ✓ Sử dụng `Navigator.push()` để chuyển màn hình
- ✓ Truyền đối tượng `Recipe` qua constructor
- ✓ Flutter tự động thêm nút Quay lại (Back)

## 🎨 Giao Diện & Styling

- ✓ Theme Material 3 với seed color cam sâu
- ✓ Card layout cho danh sách
- ✓ Icons: `restaurant`, `list`, `image_not_supported`
- ✓ Typography: Bold cho tiêu đề, regular cho nội dung
- ✓ Padding & Margin hợp lý
- ✓ BorderRadius cho hình ảnh

## 📱 Tính Năng Chính

1. **Danh sách công thức**: Hiển thị tất cả công thức
2. **Chi tiết công thức**: Xem toàn bộ thông tin
3. **Navigation**: Điều hướng mượt mà giữa các màn hình
4. **Error Handling**: Xử lý lỗi khi tải hình ảnh

## 🚀 Cách Chạy Ứng Dụng

### Bước 1: Mở Terminal

```bash
cd d:\TH_Flutter\Buoi1\ct_nauan
```

### Bước 2: Cài đặt Dependencies

```bash
flutter pub get
```

### Bước 3: Chạy Ứng Dụng

```bash
flutter run
```

Hoặc nếu có nhiều thiết bị, chọn:

```bash
flutter run -d <device-id>
```

## 📂 Cấu Trúc File

```
lib/
├── main.dart                           # Entry point + RecipeListScreen
├── models/
│   ├── recipe.dart                    # Model Recipe
│   └── recipe_data.dart              # Dữ liệu mẫu
├── screens/
│   └── recipe_detail_screen.dart     # Màn hình chi tiết
└── widgets/
    └── recipe_card.dart              # Widget Card
```

## 🔧 Công Nghệ Sử Dụng

- **Framework**: Flutter 3.x
- **Language**: Dart
- **UI Components**:
  - Scaffold, AppBar
  - ListView.builder, Card
  - Column, Row, Padding
  - SingleChildScrollView
  - InkWell
  - Text, Image (network)

## ✨ Điểm Đặc Biệt

- Giao diện thân thiện người dùng
- Xử lý lỗi hình ảnh
- Navigation mượt mà
- Code tổ chức rõ ràng theo tầng (Model - Widget - Screen)
- Styling nhất quán với Material Design

## 🎯 Yêu Cầu Đã Hoàn Thành

### ✅ Màn hình chính (Danh sách)

- Scaffold ✓
- AppBar với tiêu đề ✓
- ListView.builder ✓
- Card/ListTile mỗi mục ✓
- StatelessWidget ✓

### ✅ Màn hình chi tiết

- Scaffold với AppBar + nút Quay lại ✓
- Column & Padding ✓
- Hình ảnh lớn ✓
- Danh sách nguyên liệu ✓
- Các bước thực hiện ✓
- StatelessWidget ✓

### ✅ Điều hướng & Truyền dữ liệu

- Navigator.push() ✓
- Truyền dữ liệu qua constructor ✓

### ✅ Dữ liệu

- Class Recipe ✓
- Danh sách tĩnh công thức ✓

## 🎉 Hoàn Thành!

Dự án của bạn đã sẵn sàng chạy. Hãy nhấn **F5** hoặc chạy `flutter run` để xem ứng dụng hoạt động!
