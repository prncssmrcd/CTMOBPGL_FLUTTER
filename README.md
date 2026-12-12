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
repository-root/
├── README.md
└── mercado_mobprog/
    ├── android/
    ├── assets/
    ├── lib/
    │   ├── screens/
    │   ├── widgets/
    │   ├── constants.dart
    │   └── main.dart
    ├── test/
    ├── pubspec.yaml
    └── analysis_options.yaml
```

## Lab Activity 1A discussion

Each post has nullable asset and network image values. `PostCard` uses a Dart collection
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

## Lab Activity 3A discussion

The Profile screen reuses the same `PostCard` component used by the newsfeed,
so profile posts and feed posts share one layout and behavior. The
`CustomButton` widget provides elevated, outlined, and text button styles,
while `CustomInformation` is reused for notification information and About-tab
items.

`AdaptiveImage` accepts an asset path or a network URL. It checks for empty
values and uses a fallback icon, while `errorBuilder` handles missing or
unavailable images. This lets the feed, notifications, profile header, and
photo grid share the same image behavior.

The Profile screen contains Posts, About, and Photos tabs. The Photos tab uses
`GridView.builder`, and the About tab uses reusable information cards. The main
challenge was integrating tabbed content with the existing bottom navigation
without duplicating post layouts. `NestedScrollView`, `TabBarView`, and shared
widgets keep the profile screen organized and reusable.

## Screenshots and verification

Add the required before-and-after screenshots before submitting. Verify that
all ten posts, all twenty notifications, every navigation tab, dynamic titles,
images, Like behavior, and the Profile Posts/About/Photos tabs work on the
emulator.

```bash
flutter pub get
dart format lib test
flutter analyze
flutter test
flutter build apk --debug
```

## Lab 3A submission commands

```bash
git checkout -b lab_act3
git add .
git commit -m "lab_act3"
git push origin lab_act3
```
