# pub.dev

<!-- 

# Atajos

Ctrl + . = menu


 -->



```sh
rm -fr * && rm -fr .*
flutter create . --org com.frankgp --project-name app --empty --platforms android

flutter run
flutter run --release

# https://pub.dev/packages/provider
# https://pub.dev/packages/video_player
# https://i.pravatar.cc/300

flutter pub add provider
flutter pub add http
flutter pub add dio
flutter pub add intl # format number
flutter pub add animate_do # de fernando herrera
flutter pub add video_player@2.9.2
flutter pub add go_router
flutter pub add flutter_riverpod

flutter pub add flutter_slidable
flutter pub add hive_flutter # localstorage

code android/app/src/main/AndroidManifest.xml
<uses-permission android:name="android.permission.INTERNET"/>

flutter build apk
adb install build/app/outputs/flutter-apk/app-release.apk

flutter build appbundle
explorer build\\app\\outputs\\bundle\\release
keytool -printcert -jarfile build/app/outputs/bundle/release/app-release.aab

adb uninstall com.frankgp.dev
adb shell am start -a android.intent.action.VIEW "market://details?id=com.frankgp.dev"
adb shell am start -a android.intent.action.VIEW "market://details?id=com.frankgp.widgets"

adb devices
adb shell settings get global stay_on_while_plugged_in
adb shell settings put global stay_on_while_plugged_in 2
# 0 = desactivado
# 1 = solo cargador AC
# 2 = solo USB
# 3 = AC + USB
# 4 = carga inalámbrica
# 7 = AC + USB + inalámbrica

flutter clean
flutter pub get
flutter run

# 07\android\gradle.properties
kotlin.incremental=false
kotlin.incremental.useClasspathSnapshot=false
# OR
PUB_CACHE=E:\builds\pub-cache
echo $PUB_CACHE
flutter pub cache repair

```

```sh
# snippets
stles
mateapp
```

# Notes

- curso intermedio de Flutter para crear widget en pub
- create type from json https://app.quicktype.io/
