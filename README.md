# Laboratory Activity 1A — File Structuring

This Flutter project is a Facebook-like feed for Laboratory Activity 1A.

## Before running

1. Rename the project folder to `mercado_mobprog`.
2. The project name in `pubspec.yaml` is already `mercado_mobprog`.
3. Post 1 is by Princess Nicole Mercado. Post 2 uses the fictional classmate
   Sofiya Reyes; replace her with a real classmate if your instructor requires one.
4. Replace the avatar in `lib/widgets/newsfeed_card.dart` with your profile image if you have one. The current `CircleAvatar` is a safe placeholder.
5. Put a picture at `assets/images/post_image.png` for the classmate's post. If no picture is available, the app displays a placeholder when the image fails to load.

## Discussion: showing an image only when a post has one

The `Post` model uses a nullable `String? imageAsset`. A post without an image sets
`imageAsset` to `null`, while a post with an image receives an asset path such as
`assets/images/post_image.png`. The `NewsFeedCard` checks that value with a Dart
collection `if`:

```dart
if (imageAsset != null) ...[
  Image.asset(imageAsset!),
]
```

Therefore, the image widget is inserted only for posts that have an asset path.
The `errorBuilder` supplies a grey placeholder if the path is present but the
file is missing. This prevents the whole card from crashing and still makes the
image area visible during testing.

The Like, Comment, and Share controls are also reusable `_ActionButton` widgets.
The Like button calls `onLike`, which updates the selected post's like count in
`NewsFeedScreen`.

## Run and check

```bash
flutter pub get
flutter analyze
flutter run
```

Check that the Home tab shows two posts, the second post has an image or
placeholder, tapping Like increases its count, and Notifications opens the
second bottom-navigation page.

## Submission commands

Run these from the project root after replacing all placeholders and taking the
required screenshots:

```bash
git checkout -b lab_act1
git add .
git commit -m "lab_act1"
git push -u origin lab_act1
```
