plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.romantic_gallery"
    compileSdk = flutter.compileSdkVersion
    
    // PERBAIKAN: Menetapkan versi NDK secara eksplisit.
    // Pastikan Anda menginstall NDK versi ini di Android Studio SDK Manager (tab SDK Tools).
    // Jika masih error, ganti string ini dengan versi NDK yang Anda miliki (cek folder ndk di Android SDK).
    ndkVersion = "26.1.10909125"

    compileOptions {
        // PERBAIKAN: Menggunakan Java 17 sesuai dengan JDK dan Gradle 8.10 Anda
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        // PERBAIKAN: Target JVM disamakan ke 17
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    defaultConfig {
        applicationId = "com.example.romantic_gallery"
        
        // PERBAIKAN: Set minSdk ke 23 agar aman untuk plugin maps/geolocator
        minSdk = 23 
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}