# 📂 EduMarket - Cấu trúc Project Chi Tiết

## 🌲 File Tree

```
edumarket/
│
├── android/
│   └── app/
│       ├── google-services.json          # ⚠️ CẦN TẢI TỪ FIREBASE
│       └── build.gradle                  # Configure Firebase plugin
│
├── lib/
│   ├── data/                             # 📦 DATA LAYER
│   │   ├── datasources/
│   │   │   ├── auth_remote_datasource.dart      # Firebase Auth API calls
│   │   │   └── course_remote_datasource.dart    # Firestore Course API calls
│   │   │
│   │   ├── models/
│   │   │   ├── user_model.dart                  # UserEntity + JSON serialization
│   │   │   └── course_model.dart                # CourseEntity + JSON serialization
│   │   │
│   │   └── repositories_impl/
│   │       ├── auth_repository_impl.dart        # Implement AuthRepository
│   │       └── course_repository_impl.dart      # Implement CourseRepository
│   │
│   ├── domain/                           # 🎯 DOMAIN LAYER (Business Logic)
│   │   ├── entities/
│   │   │   ├── user_entity.dart                 # User business object
│   │   │   └── course_entity.dart               # Course business object
│   │   │
│   │   ├── repositories/
│   │   │   ├── auth_repository.dart             # Abstract Auth contract
│   │   │   └── course_repository.dart           # Abstract Course contract
│   │   │
│   │   └── usecases/
│   │       ├── auth/
│   │       │   ├── login_usecase.dart           # Login business logic
│   │       │   ├── register_usecase.dart        # Register business logic
│   │       │   ├── logout_usecase.dart          # Logout business logic
│   │       │   └── get_current_user_usecase.dart
│   │       │
│   │       └── course/
│   │           ├── get_courses_usecase.dart     # Get courses list logic
│   │           └── get_course_detail_usecase.dart
│   │
│   ├── presentation/                     # 🎨 PRESENTATION LAYER (UI)
│   │   ├── blocs/
│   │   │   ├── auth/
│   │   │   │   ├── auth_bloc.dart               # Auth state management
│   │   │   │   ├── auth_event.dart              # Auth events
│   │   │   │   └── auth_state.dart              # Auth states
│   │   │   │
│   │   │   └── course/
│   │   │       ├── course_bloc.dart             # Course state management
│   │   │       ├── course_event.dart            # Course events
│   │   │       └── course_state.dart            # Course states
│   │   │
│   │   ├── screens/
│   │   │   ├── splash_screen.dart               # Initial loading screen
│   │   │   ├── auth/
│   │   │   │   ├── login_screen.dart            # Login UI
│   │   │   │   └── register_screen.dart         # Register UI
│   │   │   ├── home/
│   │   │   │   └── home_screen.dart             # Course list UI
│   │   │   └── course/
│   │   │       └── course_detail_screen.dart    # Course detail UI
│   │   │
│   │   └── widgets/
│   │       └── course_card.dart                 # Reusable course card widget
│   │
│   ├── injection_container.dart          # 💉 Dependency Injection setup
│   └── main.dart                         # 🚀 App entry point
│
├── pubspec.yaml                          # 📦 Dependencies
└── README.md                             # 📖 Documentation

```

## 🔍 Chi tiết từng Layer

### 1️⃣ DATA LAYER

**Nhiệm vụ**: Xử lý data sources (Firebase, API, Local DB)

#### 📁 datasources/
- **auth_remote_datasource.dart**
    - `login()`: