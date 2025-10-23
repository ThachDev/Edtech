# 📱 EduMarket - Mini Marketplace App cho Sàn Giáo Dục

## 🏗️ Kiến trúc dự án

Dự án áp dụng **Clean Architecture + BLoC Pattern**:

```
lib/
├── data/                    # Data Layer - Xử lý data sources
│   ├── datasources/         # Remote/Local data sources
│   ├── models/              # Data models với serialization
│   └── repositories_impl/   # Implementation của repositories
├── domain/                  # Domain Layer - Business logic
│   ├── entities/            # Business entities
│   ├── repositories/        # Abstract repositories
│   └── usecases/            # Use cases (business rules)
├── presentation/            # Presentation Layer - UI
│   ├── blocs/               # BLoC state management
│   ├── screens/             # Các màn hình
│   └── widgets/             # Reusable widgets
├── injection_container.dart # Dependency injection
└── main.dart                # Entry point
```

## 🚀 Hướng dẫn Setup (Ngày 1)

### 1. Cài đặt Flutter Dependencies

```bash
flutter pub get
```

### 2. Setup Firebase

#### a. Tạo Firebase Project
1. Truy cập [Firebase Console](https://console.firebase.google.com/)
2. Tạo project mới với tên "EduMarket"
3. Thêm Android app với package name: `com.example.edumarket`

#### b. Download Configuration Files
1. Download `google-services.json` cho Android
2. Đặt file vào: `android/app/google-services.json`

#### c. Configure Android
Thêm vào `android/build.gradle`:
```gradle
buildscript {
    dependencies {
        classpath 'com.google.gms:google-services:4.3.15'
    }
}
```

Thêm vào `android/app/build.gradle`:
```gradle
apply plugin: 'com.google.gms.google-services'

android {
    defaultConfig {
        minSdkVersion 21  // Quan trọng cho Firebase
    }
}
```

### 3. Enable Firebase Services

Trong Firebase Console:

#### Authentication
1. Vào **Authentication** > **Sign-in method**
2. Enable **Email/Password**

#### Firestore Database
1. Vào **Firestore Database** > **Create database**
2. Chọn mode: **Start in test mode** (cho development)
3. Chọn location gần nhất

#### Storage
1. Vào **Storage** > **Get started**
2. Chọn **Start in test mode**

### 4. Tạo Firestore Rules (Tạm thời cho development)

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users collection
    match /users/{userId} {
      allow read: if request.auth != null;
      allow write: if request.auth != null && request.auth.uid == userId;
    }
    
    // Courses collection
    match /courses/{courseId} {
      allow read: if request.auth != null;
      allow write: if request.auth != null;
    }
  }
}
```

### 5. Tạo Sample Data (Optional)

Thêm vài khóa học mẫu vào Firestore collection `courses`:

```json
{
  "title": "Flutter Cơ Bản",
  "description": "Khóa học Flutter từ đầu cho người mới bắt đầu",
  "price": 999000,
  "imageUrl": "https://picsum.photos/400/300?random=1",
  "teacherId": "teacher123",
  "teacherName": "Nguyễn Văn A",
  "enrolledCount": 45,
  "createdAt": ["Firebase Timestamp"]
}
```

### 6. Run Application

```bash
flutter run
```

## 📋 Chức năng đã hoàn thành

### ✅ Authentication Flow
- [x] Đăng ký tài khoản (Email/Password)
- [x] Đăng nhập
- [x] Đăng xuất
- [x] Lưu thông tin user vào Firestore (name, email, role)
- [x] Auto-check auth status khi khởi động

### ✅ Course Management
- [x] Hiển thị danh sách khóa học
- [x] Xem chi tiết khóa học
- [x] Load data từ Firestore realtime
- [x] Pull to refresh

### ✅ Architecture
- [x] Clean Architecture structure
- [x] BLoC pattern cho state management
- [x] Dependency Injection với GetIt
- [x] Repository pattern
- [x] Use Cases

## 🎯 Flow của Application

```
Splash Screen
    ↓
Check Auth Status
    ├─→ Authenticated → Home Screen
    └─→ Not Authenticated → Login Screen
            ↓
        Register Screen (optional)
            ↓
        Home Screen (List Courses)
            ↓
        Course Detail Screen
```

## 📦 Dependencies chính

- **firebase_core**: Firebase initialization
- **firebase_auth**: Authentication
- **cloud_firestore**: Database
- **firebase_storage**: File storage
- **flutter_bloc**: State management
- **get_it**: Dependency injection
- **dartz**: Functional programming (Either)
- **equatable**: Value equality
- **cached_network_image**: Image caching

## 🔄 BLoC Pattern Flow

```
UI (Widget)
    ↓ dispatch event
AuthBloc/CourseBloc
    ↓ call
UseCase
    ↓ call
Repository
    ↓ call
DataSource (Firebase)
    ↓ return data
Repository
    ↓ return Either<Error, Data>
UseCase
    ↓ emit state
BLoC
    ↓ rebuild
UI (Widget)
```

## 🛠️ Testing

### Test đăng ký
1. Mở app
2. Click "Chưa có tài khoản? Đăng ký ngay"
3. Nhập thông tin và chọn vai trò (Student/Teacher)
4. Click "Đăng ký"

### Test đăng nhập
1. Nhập email và password đã đăng ký
2. Click "Đăng nhập"

### Test Course List
1. Sau khi đăng nhập, xem danh sách khóa học
2. Pull down để refresh
3. Click vào một khóa học để xem chi tiết

## 📝 Notes cho Ngày 2

Các tính năng cần thêm:
- [ ] Chat realtime giữa học viên và giảng viên
- [ ] Profile management
- [ ] Course enrollment
- [ ] Payment integration
- [ ] Course content (videos, documents)
- [ ] Reviews and ratings
- [ ] Search and filter courses

## 🐛 Troubleshooting

### Firebase initialization failed
- Kiểm tra `google-services.json` đã được đặt đúng vị trí
- Kiểm tra package name trong Firebase Console khớp với `android/app/build.gradle`

### Build failed - minSdkVersion
- Đảm bảo `minSdkVersion` >= 21 trong `android/app/build.gradle`

### Firestore permission denied
- Kiểm tra Firestore Rules đã được cấu hình đúng
- Đảm bảo user đã đăng nhập (Authentication)

## 📚 Tài liệu tham khảo

- [Flutter Documentation](https://docs.flutter.dev/)
- [Firebase Flutter Setup](https://firebase.google.com/docs/flutter/setup)
- [BLoC Pattern](https://bloclibrary.dev/)
- [Clean Architecture](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)