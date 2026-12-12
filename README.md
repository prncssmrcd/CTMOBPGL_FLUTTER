# Mercado Connect

Mercado Connect is a Flutter social-media application created for Laboratory
Activities 1A and 2A. It demonstrates reusable widgets, responsive layouts,
dynamic lists, optional images, and bottom-tab navigation.

## Technologies and features

- Flutter and Dart
- `flutter_screenutil: ^5.9.3`
- `provider: ^6.1.5`
- Ten dynamic newsfeed posts
- Twenty dynamic notifications
- Conditional post images and profile avatars
- Like, Comment, Share, and comment-input widgets
- Dynamic AppBar titles and four navigation destinations
- Centralized Mercado Connect color and spacing tokens

## Project structure

```text
mercado_mobprog/
├── android/
├── assets/
├── lib/
│   ├── screens/
│   ├── widgets/
│   ├── constants.dart
│   └── main.dart
├── test/
├── README.md
├── pubspec.yaml
└── analysis_options.yaml
```

## Lab Activity 1A discussion

Each post has a nullable `imageAsset`. `NewsFeedCard` uses a Dart collection
`if` to display `Image.asset` only when that value is not null. Posts without
images therefore do not create an empty image area. The `errorBuilder` shows a
placeholder if an image file cannot load. Like, Comment, and Share are reusable
action widgets, and the Like callback updates the selected post with `setState`.

## Lab Activity 2A discussion

Posts and notifications are stored as data collections. `ListView.builder`
creates the ten post cards, while `ListView.separated` creates the twenty
notification widgets. This avoids duplicating UI code and makes the lists easy
to update. The main challenges were keeping repeated layouts consistent and
supporting posts with and without images. Reusable widgets and centralized
design tokens in `constants.dart` solved these issues.

## Screenshots and verification

Add the required before-and-after screenshots before submitting. Verify that
all ten posts, all twenty notifications, every navigation tab, dynamic titles,
images, and Like behavior work on the emulator.

```bash
flutter pub get
dart format lib test
flutter analyze
flutter test
flutter build apk --debug
```

## Lab 2A submission commands

```bash
git checkout -b lab_act2
git add .
git commit -m "lab_act2"
git push origin lab_act2
```
