plugins {
    id("com.android.application")
    id("kotlin-android")
    // FlutterFire Configuratio
    // The Flutter Gradle Plugin must be applied after Android and Kotlin
    id("dev.flutter.flutter-gradle-plugin")
    id("com.google.gms.google-services")
}

android {
    namespace = "com.example.bus_tracker_app"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    defaultConfig {
        applicationId = "com.example.bus_tracker_app"
        minSdk = flutter.minSdkVersion //  safer for Firebase (override flutter.minSdkVersion if needed)
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = "11"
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

dependencies {
    // Required for Firebase
    implementation(platform("com.google.firebase:firebase-bom:33.1.2")) // latest BoM
    implementation("com.google.firebase:firebase-analytics")
}
