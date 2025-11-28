echo "Running Pub Get..."
flutter pub get

echo "Running intl_utils:generate..."
flutter pub run intl_utils:generate

echo "Running build_runner..."
dart run build_runner build --delete-conflicting-outputs

echo "Code generation completed."