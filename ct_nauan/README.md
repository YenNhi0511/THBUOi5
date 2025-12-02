# 🎉 Bộ Sưu Tập Công Thức Nấu Ăn - Recipe Collection App

## 📋 Mô Tả

Ứng dụng Flutter hiển thị danh sách công thức nấu ăn truyền thống Việt Nam. Người dùng có thể xem danh sách công thức, tìm hiểu chi tiết từng công thức bao gồm nguyên liệu, mô tả và hướng dẫn từng bước nấu.

**Status**: ✅ **Hoàn Thành 100%**

---

## ✨ Tính Năng Chính

### 📱 Màn Hình Danh Sách

- Hiển thị danh sách công thức nấu ăn
- Mỗi công thức hiển thị: hình ảnh, tên, mô tả
- Thông tin số lượng nguyên liệu và bước thực hiện
- Nhấp vào công thức để xem chi tiết

### 📄 Màn Hình Chi Tiết

- Hình ảnh lớn của công thức
- Tiêu đề và mô tả chi tiết
- Danh sách **nguyên liệu** đầy đủ
- **Các bước thực hiện** chi tiết với số thứ tự
- Giao diện cuộn mượt mà

### 🧭 Navigation

- Chuyển đổi mượt mà giữa màn hình
- Nút "Quay lại" tự động
- Truyền dữ liệu an toàn qua navigator

---

## 🥘 Công Thức Có Sẵn

1. **Phở Bò** - Món ăn truyền thống Việt Nam
2. **Gỏi Cuốn** - Cuốn tươi với tôm, thịt
3. **Cơm Rang Dứa** - Cơm rang thơm ngon
4. **Bánh Chưng** - Bánh truyền thống Tết
5. **Chè Ba Màu** - Đồ uống mát lạnh

---

## 🚀 Hướng Dẫn Chạy

### Yêu Cầu

- Flutter SDK
- Dart SDK
- Android Emulator / iOS Simulator
- Hoặc thiết bị vật lý

### Cài Đặt

```bash
# Điều hướng đến project
cd d:\TH_Flutter\Buoi1\ct_nauan

# Cài đặt dependencies
flutter pub get

# Chạy ứng dụng
flutter run
```

### Phím Tắt

- `r` - Hot reload
- `R` - Hot restart
- `q` - Thoát

---

## 📁 Cấu Trúc Project

```
lib/
├── main.dart                        # Entry point + Màn hình danh sách
├── models/
│   ├── recipe.dart                 # Model Recipe class
│   └── recipe_data.dart            # Dữ liệu 5 công thức mẫu
├── screens/
│   └── recipe_detail_screen.dart  # Màn hình chi tiết
└── widgets/
    └── recipe_card.dart            # Widget Card cho danh sách
```

---

## 🎨 Giao Diện

- **Theme**: Material 3
- **Màu chính**: Deep Orange (#FF5722)
- **Responsive**: Tự động điều chỉnh theo kích thước màn hình
- **Icons**: Sử dụng Material Icons

---

## 💡 Công Nghệ Sử Dụng

- **Framework**: Flutter 3.x
- **Language**: Dart
- **UI Framework**: Material Design 3
- **Navigation**: Flutter Navigator
- **State**: StatelessWidget

---

## 📚 Tài Liệu Bổ Sung

- **`GUIDE.md`** - Hướng dẫn chi tiết & Tham khảo
- **`ARCHITECTURE.md`** - Kiến trúc ứng dụng
- **`PROJECT_COMPLETION.md`** - Danh sách hoàn thành

---

## ✅ Yêu Cầu Hoàn Thành

### Màn hình Chính

- ✅ Scaffold & AppBar
- ✅ ListView.builder
- ✅ RecipeCard widget
- ✅ StatelessWidget

### Màn hình Chi Tiết

- ✅ Scaffold & AppBar
- ✅ Column & Padding layout
- ✅ Hình ảnh lớn
- ✅ Danh sách nguyên liệu
- ✅ Các bước thực hiện
- ✅ StatelessWidget

### Navigation

- ✅ Navigator.push()
- ✅ Truyền dữ liệu

### Dữ Liệu

- ✅ Recipe class
- ✅ 5 công thức mẫu

---

## 🔧 Mở Rộng & Cải Thiện

### Có Thể Thêm

- Search công thức
- Favorites (yêu thích)
- Ratings & Comments
- Database (SQLite/Firebase)
- Chia sẻ công thức
- Images từ camera/gallery

---

## 📞 Hỗ Trợ

Tham khảo tài liệu Flutter chính thức:

- [Flutter Documentation](https://flutter.dev/docs)
- [Flutter Widgets](https://flutter.dev/docs/development/ui/widgets)

---

**Made with ❤️ using Flutter**
