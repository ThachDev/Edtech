# 🎓 **EduTech - Mini Marketplace App (Flutter Internship Test)**

## 📖 Giới thiệu
**EduTech** là ứng dụng mô phỏng **sàn giao dịch giáo dục** (Mini Marketplace App), nơi người dùng có thể:
- Đăng ký tài khoản và đăng nhập bằng Email/Password
- Xem danh sách khóa học được chia sẻ
- Xem chi tiết từng khóa học theo thời gian thực

Ứng dụng được phát triển trong khuôn khổ **bài test thực tập sinh Mobile (Flutter)** nhằm thể hiện:
- Kỹ năng phát triển ứng dụng bằng **Flutter**
- Áp dụng **Clean Architecture + BLoC pattern**
- Tích hợp **Firebase (Auth, Firestore)**

---

## 🚀 **Công nghệ sử dụng**
| Thành phần | Công nghệ                                         |
|-------------|---------------------------------------------------|
| Frontend | Flutter 3.9.x                                     |
| State Management | Flutter BLoC                                      |
| Architecture | Clean Architecture (Data – Domain – Presentation) |
| Backend | Firebase (Auth, Firestore, Storage)               |
| Dependency Injection | GetIt                                             |
| Database | Cloud Firestore (Realtime)                        |

---

## 📋 **Chức năng đã hoàn thành**

### ✅ **Authentication Flow**
- [x] Đăng ký tài khoản (Email/Password)
- [x] Đăng nhập / Đăng xuất
- [x] Lưu thông tin user vào Firestore (name, email, role)
- [x] Tự động kiểm tra trạng thái đăng nhập (Auto-check Auth Status)

### ✅ **Course Management**
- [x] Hiển thị danh sách khóa học (realtime từ Firestore)
- [x] Xem chi tiết khóa học
- [x] Pull-to-refresh danh sách
- [x] Dữ liệu cập nhật tự động khi Firestore thay đổi

### ✅ **Architecture & Technical**
- [x] Clean Architecture 3-layer (Data, Domain, Presentation)
- [x] BLoC pattern cho state management
- [x] Dependency Injection với GetIt
- [x] Repository + UseCase pattern
- [x] Giao diện thân thiện, dễ thao tác

---

## ⚙️ **Cấu trúc thư mục (Clean Architecture)**

```yaml
lib:
  data: # 📦 DATA LAYER
    datasources:
      auth_remote_datasource.dart: "Firebase Auth API calls"
      course_remote_datasource.dart: "Firestore Course API calls"
    models:
      user_model.dart: "UserEntity + JSON serialization"
      course_model.dart: "CourseEntity + JSON serialization"
    repositories_impl:
      auth_repository_impl.dart: "Implement AuthRepository"
      course_repository_impl.dart: "Implement CourseRepository"

  domain: # 🎯 DOMAIN LAYER (Business Logic)
    entities:
      user_entity.dart: "User business object"
      course_entity.dart: "Course business object"
    repositories:
      auth_repository.dart: "Abstract Auth contract"
      course_repository.dart: "Abstract Course contract"
    usecases:
      auth:
        login_usecase.dart: "Login business logic"
        register_usecase.dart: "Register business logic"
        logout_usecase.dart: "Logout business logic"
        get_current_user_usecase.dart: "Get current user"
      course:
        get_courses_usecase.dart: "Get courses list logic"
        get_course_detail_usecase.dart: "Get course detail logic"

  presentation: # 🎨 PRESENTATION LAYER (UI)
    blocs:
      auth:
        auth_bloc.dart: "Auth state management"
        auth_event.dart: "Auth events"
        auth_state.dart: "Auth states"
      course:
        course_bloc.dart: "Course state management"
        course_event.dart: "Course events"
        course_state.dart: "Course states"
    screens:
      splash_screen.dart: "Initial loading screen"
      auth:
        login_screen.dart: "Login UI"
        register_screen.dart: "Register UI"
      home:
        home_screen.dart: "Course list UI"
      course:
        course_detail_screen.dart: "Course detail UI"
    widgets:
      course_card.dart: "Reusable course card widget"

  injection_container.dart: "💉 Dependency Injection setup"
  main.dart: "🚀 App entry point"
```
--- 

## ⚡ Cách cài đặt & chạy
```bash
git clone https://github.com/ThachDev/Edtech.git
cd Edtech
flutter pub get
flutter run
```
🔥 Firebase đã được cấu hình sẵn
Reviewer chỉ cần clone & run, không cần setup thêm.

👨‍💻 Tác giả: Huỳnh Đặng Thiên Thạch
📧 Email: thachhuynh.dev@gmail.com
📅 Hoàn thành: Tháng 10 / 2025