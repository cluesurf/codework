// settings.gradle.kts: rootProject.name = "hello-demo"
// Build project with Gradle: ./gradlew build
plugins {
    `java-library`
}

group = "com.example"
version = "1.0.0"

repositories {
    mavenCentral()
}

dependencies {
    implementation("org.slf4j:slf4j-api:2.0.16")
    testImplementation("org.junit.jupiter:junit-jupiter:5.11.0")
}
