// settings.gradle.kts coordinating :math-lib and :app-bin under one build
// Build and run both members: ./gradlew :app-bin:run
rootProject.name = "math-workspace"

include(":math-lib", ":app-bin")

dependencyResolutionManagement {
    repositories {
        mavenCentral()
    }
}

// app-bin/build.gradle.kts declares:
// dependencies { implementation(project(":math-lib")) }
// and invokes MathLib.add(2, 3) to output 5.
