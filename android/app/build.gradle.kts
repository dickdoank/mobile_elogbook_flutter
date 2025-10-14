plugins {
    id("com.android.application")
    id("com.google.gms.google-services")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.apbatech.urolog.urolog"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = "29.0.13113456"

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
        isCoreLibraryDesugaringEnabled = true
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    // Ambil versi dari pubspec.yaml (aman jika belum diset)
    val vCode: Int = flutter.versionCode?.toInt() ?: 1
    val vName: String = flutter.versionName ?: "1.0.0"

    defaultConfig {
        applicationId = "com.apbatech.urolog.urolog"
        minSdk = 26
        targetSdk = flutter.targetSdkVersion
        versionCode = vCode
        versionName = vName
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
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
}