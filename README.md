# BornoCode Student Learning App

A Flutter-based student learning application developed as part of the BornoCode Flutter Developer Assignment.

The application allows students to authenticate, explore available courses, search for courses, view course details, access lessons, and play lesson videos using the provided backend APIs.

## Features

- **Student Authentication:** Login using the backend authentication API.
- **Secure Token Storage:** Store authentication tokens using Flutter Secure Storage.
- **Course Listing:** Fetch and display available courses from the API.
- **Course Search:** Search courses by keyword.
- **Course Details:** View course information and enrollment details.
- **Lesson Listing:** Retrieve and display lessons for a selected course.
- **Video Playback:** Request lesson playback information from the backend and play video content.
- **Loading and Error Handling:** Handle loading states, API errors, empty states, and retry actions.

## Technology Stack

- Flutter & Dart
- GetX – State management and dependency injection
- Dio – HTTP API communication
- Flutter Secure Storage – Secure token storage
- Cached Network Image – Network image loading
- Video Player – Lesson video playback
- Connectivity Plus – Network connectivity support

## ScreenShots of this Application

## Login Screen
![img.png](img.png)

## Home Screen
![img_1.png](img_1.png)
![img_2.png](img_2.png)

## Search filtered
![img_3.png](img_3.png)

## Course Details
![img_4.png](img_4.png)

## Course Lessons
![img_5.png](img_5.png)


## Project Architecture

The project follows a feature-based folder structure with separation of responsibilities.

```text
lib/
├── core/
│   ├── constants/
│   ├── network/
│   ├── storage/
│   └── theme/
│
├── features/
│   ├── auth/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │
│   ├── courses/
│   │   └── presentation/
│   │
│   └── lessons/
│       └── presentation/
│
└── main.dart
```

## Backend API

**Base URL:**

`https://jobs-task-api.bornocode.com/api/v1`

The application integrates with the provided backend APIs for authentication, course information, lesson information, and video playback.

**API Documentation:**

https://jobs-task-api.bornocode.com/docs

## Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- Android Studio or VS Code
- Android Emulator or physical Android device

### Installation

1. Clone the repository:

```bash
git clone https://github.com/SUMANCR7/borno_student_app.git
```

2. Navigate to the project directory:

```bash
cd borno_student_app
```

3. Install dependencies:

```bash
flutter pub get
```

4. Run the application:

```bash
flutter run
```

## Test Login Credentials

Use the following assignment-provided test credentials:

- **Email:** student@lms.test
- **Password:** password123

## Build APK

To generate a release APK, run:

```bash
flutter build apk --release
```

The generated APK will be available at:

```text
build/app/outputs/flutter-apk/app-release.apk
```

## Known Limitations

### Course Thumbnail Display

During testing, all courses displayed the same blue thumbnail instead of their respective course images.

The course listing API returned thumbnail URLs pointing to media streaming endpoints. Multiple courses also shared the same media URLs, while some courses returned null thumbnail URLs.

The Flutter image-loading component successfully decoded the returned image data, but the expected course-specific thumbnails were not displayed. This indicates a possible backend media/thumbnail response or resource-mapping issue.

Since the student API role does not provide access to media management endpoints, the underlying media resources could not be verified or corrected from the client side.

A consistent placeholder is used where appropriate. Valid course-specific thumbnail URLs from the backend would allow the correct images to be displayed.

### Video Playback

During testing, the backend video streams produced playback errors or distorted output across multiple lessons. A public sample MP4 video played successfully, indicating that the basic Flutter video player integration works.

The issue may be related to backend media encoding or streaming configuration. Further investigation and correction of the backend media resources are required.

## Future Improvements

- Display valid course-specific thumbnails when available from the backend.
- Improve video streaming reliability and playback recovery.
- Implement course progress tracking when supported by the backend.
- Add improved offline and network-interruption handling.

## Developer

Developed as part of the BornoCode Flutter Developer Assignment.

**GitHub Repository:**  
https://github.com/SUMANCR7/borno_student_app