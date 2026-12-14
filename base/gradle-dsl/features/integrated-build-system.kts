// Build and run executable target: ./gradlew installDist
plugins {
    application
}

group = "com.example"
version = "1.0.0"

repositories {
    mavenCentral()
}

application {
    applicationName = "greet-cli"
    mainClass.set("com.example.GreetCliKt")
}

tasks.named<JavaExec>("run") {
    args("--name", "Ada")
}
