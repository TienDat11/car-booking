plugins {
    id("com.android.application")
    // START: FlutterFire Configuration
    id("com.google.gms.google-services")
    // END: FlutterFire Configuration
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.hifiveplus.carbooking"
    compileSdk = flutter.compileSdkVersion
    ndkVersion =  "27.0.12077973"

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
        isCoreLibraryDesugaringEnabled = true // Bật desugaring trong Kotlin DSL
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.hifiveplus.carbooking"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = 23
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        val mapKey = (System.getenv("MAP4D_ACCESS_KEY")
            ?: (project.findProperty("MAP4D_ACCESS_KEY") as String?))
            ?: ""

        // Thêm phần tử vào manifestPlaceholders (không gán lại)
        manifestPlaceholders["MAP4D_ACCESS_KEY"] = mapKey
    }

    buildTypes {
        release {
            // TODO: Add your own signing config for the release build.
            // Signing with the debug keys for now, so `flutter run --release` works.
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}
dependencies {
    implementation("androidx.core:core:1.12.0") // Dependency cho core library
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4") // Dependency desugaring
    implementation("com.google.guava:guava:31.1-android") // (Tùy chọn, nếu cần)
    implementation("com.google.firebase:firebase-messaging:24.0.3")
}