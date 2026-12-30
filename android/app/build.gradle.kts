import java.util.Properties

// Release signing comes from a .env file in the project root, with KEY_ALIAS,
// KEY_PASSWORD, STORE_PASSWORD and STORE_FILE (relative to android/app).
// Without it, release builds are signed with the debug key.
val env = Properties().apply {
    val file = rootProject.projectDir.parentFile.resolve(".env")
    if (file.exists()) file.reader().use { load(it) }
}

plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "nexina.omni.notes"
    compileSdk = 37
    ndkVersion = flutter.ndkVersion

    compileOptions {
        isCoreLibraryDesugaringEnabled = true
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    defaultConfig {
        applicationId = "nexina.omni.notes"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    signingConfigs {
        if (!env.isEmpty) {
            create("release") {
                keyAlias = env.getProperty("KEY_ALIAS")
                keyPassword = env.getProperty("KEY_PASSWORD")
                storeFile = file(env.getProperty("STORE_FILE"))
                storePassword = env.getProperty("STORE_PASSWORD")
            }
        }
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.findByName("release")
                ?: signingConfigs.getByName("debug")
        }
    }
}
dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
}

flutter {
    source = "../.."
}
