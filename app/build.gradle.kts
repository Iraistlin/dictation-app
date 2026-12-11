import org.jetbrains.kotlin.gradle.dsl.JvmTarget

plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
}

val runNumber = (System.getenv("GITHUB_RUN_NUMBER") ?: "1").toInt()

android {
    namespace = "app.dictation"
    compileSdk = 35

    defaultConfig {
        applicationId = "app.dictation"
        minSdk = 30
        targetSdk = 35
        versionCode = runNumber
        versionName = "0.1.$runNumber"
        ndk { abiFilters += "arm64-v8a" }
    }

    // One fixed key, so each new build installs over the last one.
    // This is a personal sideload app; the key is not a secret.
    signingConfigs {
        create("app") {
            storeFile = file("signing.keystore")
            storePassword = "dictation"
            keyAlias = "dictation"
            keyPassword = "dictation"
        }
    }

    buildTypes {
        getByName("debug") { signingConfig = signingConfigs.getByName("app") }
        getByName("release") {
            isMinifyEnabled = false
            signingConfig = signingConfigs.getByName("app")
        }
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    // The speech engine ships as an executable named libcrispasr.so. Legacy
    // packaging unpacks it into nativeLibraryDir, where the app may run it.
    packaging {
        jniLibs { useLegacyPackaging = true }
    }

    // Lets the screenshot test draw the real screens on the build machine.
    testOptions {
        unitTests { isIncludeAndroidResources = true }
    }

    lint {
        abortOnError = false
        checkReleaseBuilds = false
    }
}

kotlin {
    compilerOptions { jvmTarget.set(JvmTarget.JVM_17) }
}

dependencies {
    implementation(project(":textcore"))
    testImplementation("junit:junit:4.13.2")
    testImplementation("org.robolectric:robolectric:4.14.1")
}
