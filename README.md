
<h1>  ToDo Reminder Notification all in one App!</h1>


<p>
  Creating a App for learning and fun,hopefully with others.
  
  </p>



# flutter_remid_mex

## Legacy security maintenance

This version was verified with Flutter 2.5.3 / Dart 2.14.4, the
compatibility SDK for the existing calendar and notification plugins.
The old `archive` package is no longer required by the resolved app
dependency graph. It was previously introduced by legacy test dependencies.
Do not hand-edit `pubspec.lock`.

```sh
flutter pub get
flutter analyze
flutter test --no-sound-null-safety
```

The app still uses legacy Flutter/Dart and Android plugins. A supported
modern SDK upgrade and on-device notification testing are separate work.
