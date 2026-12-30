
import java.util.Base64
import java.util.Properties

plugins {
    id("com.android.application")
    id("dev.flutter.flutter-gradle-plugin")
}

val dartDefines = (findProperty("dart-defines") as String?).orEmpty().split(",")
    .map { String(Base64.getDecoder().decode(it)) }
val crashTest = "CRASH_TEST=true" in dartDefines

val commit = runCatching {
    providers.exec {
        commandLine("git", "rev-parse", "--short", "HEAD")
        isIgnoreExitValue = true
    }.standardOutput.asText.get().trim()
}.getOrDefault("")

val crashReports = dartDefines.firstOrNull { it.startsWith("CRASH_REPORTS=") }
    ?.substringAfter('=').orEmpty()

android {
    namespace = "io.github.sharon_xa.cinemakom"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    buildFeatures { buildConfig = true }

    sourceSets.getByName("main").kotlin.srcDir(
        if (crashTest) "src/crashTest/kotlin" else "src/noCrashTest/kotlin",
    )

    if (crashReports.startsWith("http:")) {
        sourceSets.getByName("release").manifest.srcFile("src/standIn/AndroidManifest.xml")
    }

    defaultConfig {
        applicationId = "io.github.sharon_xa.cinemakom"
        minSdk = 26
        targetSdk = flutter.targetSdkVersion
        versionCode = 5100 + flutter.versionCode
        versionName = flutter.versionName
        manifestPlaceholders["appLabel"] = "Cinema F"
        buildConfigField("String", "CRASH_REPORTS", "\"$crashReports\"")
        buildConfigField("String", "COMMIT", "\"$commit\"")
    }

    val keyProperties = Properties().apply {
        val file = rootProject.file("key.properties")
        if (file.exists()) file.inputStream().use { load(it) }
    }
    val hasReleaseKey = keyProperties.getProperty("storeFile") != null

    signingConfigs {
        if (hasReleaseKey) {
            create("release") {
                storeFile = file(keyProperties.getProperty("storeFile"))
                storePassword = keyProperties.getProperty("storePassword")
                keyAlias = keyProperties.getProperty("keyAlias")
                keyPassword = keyProperties.getProperty("keyPassword")
            }
        }
    }

    buildTypes {
        debug {
            applicationIdSuffix = ".dev"
            manifestPlaceholders["appLabel"] = "Cinema F Dev"
        }

        getByName("profile") {
            applicationIdSuffix = ".dev"
            manifestPlaceholders["appLabel"] = "Cinema F Dev"
        }

        release {
            signingConfig = signingConfigs.getByName(
                if (hasReleaseKey) "release" else "debug"
            )

            if (crashTest) {
                applicationIdSuffix = ".crashtest"
                manifestPlaceholders["appLabel"] = "Cinema F Crash Test"
            }
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}

dependencies {
    implementation("io.sentry:sentry-android-core:8.69.1")
    implementation("io.sentry:sentry-android-ndk:8.69.1")
    testImplementation("junit:junit:4.13.2")
}
