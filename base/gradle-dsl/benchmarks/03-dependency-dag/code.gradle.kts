val executedStages = mutableListOf<String>()
extra["executedStages"] = executedStages

val dagMetadata: Map<String, Map<String, Any>> = mapOf(
    "compile" to mapOf(
        "dependsOn" to emptyList<String>(),
        "inputs" to listOf("src/main.c", "src/config.h"),
        "outputs" to listOf("build/app.bin")
    ),
    "test" to mapOf(
        "dependsOn" to listOf("compile"),
        "inputs" to listOf("build/app.bin", "tests/suite.json"),
        "outputs" to listOf("build/test-report.json")
    ),
    "package" to mapOf(
        "dependsOn" to listOf("compile", "test"),
        "inputs" to listOf("build/app.bin", "build/test-report.json"),
        "outputs" to listOf("dist/service-1.0.0.tar.gz")
    )
)
extra["dagMetadata"] = dagMetadata

val appBinary = layout.buildDirectory.file("dag/build/app.bin")
val testReport = layout.buildDirectory.file("dag/build/test-report.json")
val packageArchive = layout.buildDirectory.file("dag/dist/service-1.0.0.tar.gz")

val compileTask = tasks.register("compile") {
    outputs.file(appBinary)
    doLast {
        val out = appBinary.get().asFile
        out.parentFile.mkdirs()
        out.writeText("compiled-binary\n")
        executedStages.add("compile")
    }
}

val testTask = tasks.register("test") {
    dependsOn(compileTask)
    inputs.file(appBinary)
    outputs.file(testReport)
    doLast {
        require(appBinary.get().asFile.exists())
        val out = testReport.get().asFile
        out.parentFile.mkdirs()
        out.writeText("{\"status\":\"ok\"}\n")
        executedStages.add("test")
    }
}

tasks.register("package") {
    dependsOn(compileTask, testTask)
    inputs.files(appBinary, testReport)
    outputs.file(packageArchive)
    doLast {
        require(appBinary.get().asFile.exists())
        require(testReport.get().asFile.exists())
        val out = packageArchive.get().asFile
        out.parentFile.mkdirs()
        out.writeText("packaged-archive\n")
        executedStages.add("package")
    }
}
