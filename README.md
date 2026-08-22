# 🌟 El Moasser App: The Future of Digital Education in Egypt 🎓

![App Header](https://img.shields.io/badge/El%20Moasser-Digital%20Learning%20Platform-orange?style=for-the-badge&logo=appveyor)
![Flutter](https://img.shields.io/badge/Flutter-3.10+-blue?style=for-the-badge&logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.0+-0175C2?style=for-the-badge&logo=dart)
![BLoC](https://img.shields.io/badge/State%20Management-BLoC-red?style=for-the-badge)
![Clean Architecture](https://img.shields.io/badge/Architecture-Clean%20%2B%20Modular-green?style=for-the-badge)

Welcome to the definitive **El Moasser App** repository. This is not just a study app; it's a high-tech ecosystem engineered to bridge the gap between traditional curriculum and modern digital engagement. Designed for students, parents, and educators, it delivers a high-performance experience with zero compromise on quality.

---

## 🚀 Vision & Mission
Our mission is to empower Egyptian students with the most advanced tools to excel in their academic journey. By integrating **AI**, **Gamification**, and **Interactive Content**, we turn learning into an adventure.

---

## ✨ Massive Feature Roadmap

### 📚 Learning Experience (Content & Delivery)
*   **📖 Smart Digital Library**: A categorized repository of textbooks and summaries with advanced search.
*   **📄 Interactive PDF Viewer**: Custom implementation supporting annotations, page jumping, and internal lesson linking.
*   **🎥 Advanced Video Player**: Powered by `BetterPlayer`, supporting custom overlays, quality switching, and offline playback.
*   **🎬 Educational Reels**: Vertical, bite-sized video lessons for quick revision and engagement.
*   **🌳 Subject Tree Architecture**: A hierarchical view of the curriculum, making navigation through units and lessons effortless.
*   **📖 Integrated Dictionary**: Quick-lookup linguistic tool specialized in curriculum terminology.

### 📝 Assessment & Gamification
*   **🧪 Dynamic Quiz Engine**: Support for multiple question types (MCQ, True/False) with high-fidelity rendering.
*   **➕ Math & Science Support**: Native **LaTeX** and **HTML** rendering for complex equations and scientific notation.
*   **🏆 Weekly Competitions**: Real-time leaderboards where students compete across governorates.
*   **💰 Coin & Reward System**: Earn points through learning milestones and quizzes, with custom **Coin Animations**.
*   **🗓️ Study Plan Manager**: Personalized schedules that help students stay on track with their daily goals.

### 👥 User Ecosystem
*   **👩‍🎓 Student Persona**: Full access to learning materials, quizzes, and avatar customization.
*   **👨‍👩‍👧‍👦 Parent Portal**: A specialized dashboard to monitor multiple children's progress, statistics, and scores.
*   **🎭 Avatar System**: A fully custom-built **Avatar Creator** where students can design their digital identity.
*   **💬 Real-time Chat**: Connect with technical support or educational mentors directly within the app.

### 🛠️ High-Tech Utilities
*   **🔍 AI Vision**: ML Kit integration for high-speed **Barcode & QR Scanning** for physical book integration.
*   **📊 Deep Analytics**: Comprehensive charting (FL Charts) for subject statistics, progress fractions, and general performance.
*   **🔔 Intelligent Notifications**: Firebase-powered targeted notifications for reminders and updates.
*   **🔒 Anti-Piracy Measures**: Built-in **Screenshot Prevention** and **Root/Jailbreak Detection** to protect intellectual property.

---

## 🏗️ Technical Architecture (Deep Dive)

The app follows a **Domain-Driven Clean Architecture** combined with a **Feature-First** modular approach.

### 📁 Directory Breakdown
| Directory | Responsibility |
| :--- | :--- |
| `lib/core` | Core logic: DI, Networking, Routing, Services, and global Theming. |
| `lib/features` | Self-contained modules (Login, Quiz, Library, etc.). Each has its own Data/Logic/UI layers. |
| `lib/flavors` | Environment management (Dev, Staging, Production). |
| `lib/generated` | Type-safe models and API clients generated via `build_runner`. |
| `assets/` | Optimized SVG icons, Lottie animations, and custom typography (Tajawal). |

### 🧠 Core Services
-   **Audio Service**: Specialized background audio management for lessons.
-   **Navigation Service**: Global context-less navigation for complex routing.
-   **Network Connection Service**: Real-time monitoring of internet status with interactive UI banners.
-   **Usage Service**: Tracking student engagement and time spent on lessons.

---

## 🛠️ Tech Stack & Dependencies

### **Core**
- **Networking**: `Dio` & `Retrofit` (Type-safe REST API).
- **Injection**: `Get_it` (High-performance Service Locator).
- **State**: `Flutter BLoC` (Reactive state management).
- **Logic**: `Freezed` & `JsonSerializable` (Immutable data classes).

### **UI & Experience**
- **Theming**: Custom design system with `ScreenUtil` for perfect responsiveness.
- **Animations**: `Lottie` & custom `Painter` based animations.
- **Visuals**: `Flutter SVG`, `Cached Network Image`, `Carousel Slider`.

---

## 🏁 Getting Started for Developers

### 📋 Prerequisites
- Flutter SDK `^3.10.0`
- Cocoapods (for iOS)
- Java 11+ / Gradle 7.0+

### ⚙️ Installation

1.  **Clone the Repository**
    ```bash
    git clone https://gitlab.emmobank.com/elmoasser/mobile-app/elmoasser-app.git
    ```
2.  **Install Packages**
    ```bash
    flutter pub get
    ```
3.  **Run Build Runner**
    *(Wait for it to finish to avoid "file not found" errors)*
    ```bash
    dart run build_runner build --delete-conflicting-outputs
    ```
4.  **Run with Flavor**
    ```bash
    flutter run --flavor staging -t lib/main_staging.dart
    ```

---

## 👥 The Brains Behind El Moasser

| Member | Portfolio | Role | Expertise |
| :--- | :--- | :--- | :--- |
| **Haitham Magdy** | 👨‍💻 [Contact](mailto:haitham.magdy@gpseducation.com) | **Lead Mobile Architect** | Flutter Expert, System Design, Lead Implementation |
| **Mina Nady** | 🚀 [Contact](mailto:mina.nady@gpseducation.com) | **Senior Mobile Engineer** | BLoC Specialist, UI/UX Implementation, Core Services |

---

## 🛡️ Stability & Quality
-   **SonarQube Integration**: Static code analysis for maintainability.
-   **GitLab CI/CD**: Automated pipelines for testing and deployment.
-   **Flavor Support**: Isolated environments for testing and production.

---

> [!TIP]
> **Performance Note**: Always ensure you run the app in **Release Mode** for the smoothest experience with Lottie animations and large PDF files.

---
*© 2024 El Moasser App Development Team. Empowering the future of education in Egypt.* 🇪🇬
