// Generate lockfile: ./gradlew dependencies --write-locks
// Rebuild locked with integrity verification: ./gradlew build --verification-mode=strict
plugins {
    `java-library`
}

repositories {
    mavenCentral()
}

dependencyLocking {
    lockAllConfigurations()
    lockMode.set(LockMode.STRICT)
}

dependencies {
    implementation("com.example:helper-lib:[1.0,2.0)")
}
