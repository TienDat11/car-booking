$Date = Get-Date -Format "yyyyMMdd-HHmmss"
$ApkName = "car-booking-$Date.apk"
$OutputPath = "build\app\outputs\flutter-apk\app-release.apk"
$BuildDir = "build-apk"

Write-Host "Building: $ApkName"

# Tạo thư mục lưu APK nếu chưa có
if (!(Test-Path $BuildDir)) {
    New-Item -ItemType Directory -Force -Path $BuildDir | Out-Null
}

flutter clean
flutter pub get
flutter build apk --release

if (Test-Path $OutputPath) {
    $Destination = Join-Path $BuildDir $ApkName
    Copy-Item $OutputPath $Destination -Force
    $SizeMB = [math]::Round((Get-Item $Destination).Length / 1MB, 2)
    Write-Host "SUCCESS! APK: $ApkName ($SizeMB MB)"
    Write-Host "Path: $(Get-Location)\$BuildDir\$ApkName"
} else {
    Write-Host "FAILED! APK not found"
}