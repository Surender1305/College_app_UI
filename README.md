# PJP College Portal - Flutter App

A comprehensive college management system built with Flutter, designed for Students, Faculty, and Admin.

## Features Implemented

- **Theming & Design System**: Custom theme with Navy Slate and Gold accents, consistent with the provided designs.
- **Splash Screen**: Animated branding intro with loading bar.
- **Role-based Authentication**: Login screen with role selection (Student, Faculty, Admin).
- **Admin Module**:
    - **Dashboard**: Stats overview (Student count, attendance, fees), quick stats with progress bars, and resource management.
    - **User Management**: Searchable user list, role-based tabs, and a "Quick Create" form.
- **Student Module**:
    - **Dashboard**: Academic overview, low attendance warnings, fee reminders, and "Today's Classes" timeline.
    - **Notice Board**: Pinned announcements, recent updates with file download options, and an academic calendar.
- **Faculty Module**: Initial shell implementation.

## Project Structure

```
lib/
├── core/
│   ├── theme/          # AppColors, AppTheme
│   └── widgets/        # Shared UI components
└── features/
    ├── splash/         # Splash Screen
    ├── auth/           # Login Screen
    ├── admin/          # Admin Dashboard & User Management
    ├── student/        # Student Dashboard & Notice Board
    └── faculty/        # Faculty Dashboard
```

## Getting Started

1. Ensure Flutter is installed.
2. Run `flutter pub get` to fetch dependencies.
3. Run `flutter run` to launch the app.
