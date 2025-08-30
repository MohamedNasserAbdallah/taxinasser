import java.util.Properties
import java.io.FileInputStream

val keyPropertiesFile = rootProject.file("../key.properties") // Assumes key.properties is in the android directory
val keyProperties = Properties()
if (keyPropertiesFile.exists()) {
    keyProperties.load(FileInputStream(keyPropertiesFile))
}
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
    namespace = "com.nashama.rider"
    compileSdk = 36
    ndkVersion = "27.0.12077973"
    signingConfigs {
        create("release") {
            // Load from key.properties
            storeFile = file(keyProperties.getProperty("storeFile", "nashama-release-key.jks"))
            storePassword = keyProperties.getProperty("storePassword", "12345678")
            keyAlias = keyProperties.getProperty("keyAlias", "upload")
            keyPassword = keyProperties.getProperty("keyPassword", "12345678")
        }
    }
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
        isCoreLibraryDesugaringEnabled = true  
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.nashama.rider"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = 21
        targetSdk = 36
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }


    buildTypes {
        release {
            isMinifyEnabled = false // Consider enabling for production
            isShrinkResources = false // Consider enabling for production
            // Use the signing config created above for release builds
            signingConfig = signingConfigs.getByName("release")
        }
    }
}

dependencies {
  coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
}

flutter {
    source = "../.."
}
