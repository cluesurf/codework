// Kotlin's K2 compiler is written in Kotlin and bootstraps itself via Gradle:
// ./gradlew dist -Pbootstrap.kotlin.version=<stage1>

fun verifyBootstrapFixpoint(stage2Hash: String, stage3Hash: String): Boolean =
    stage2Hash == stage3Hash

fun main() {
    val stage2Digest = "sha256:k2-compiler-fixpoint"
    val stage3Digest = "sha256:k2-compiler-fixpoint"
    println(verifyBootstrapFixpoint(stage2Digest, stage3Digest))
}
