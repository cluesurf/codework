// Run target chain: ./gradlew reportHtml
val rawCsv = layout.projectDirectory.file("raw.csv")
val summaryJson = layout.buildDirectory.file("summary.json")
val reportHtml = layout.buildDirectory.file("report.html")

val summaryTask = tasks.register("summaryJson") {
    inputs.file(rawCsv)
    outputs.file(summaryJson)
    doLast {
        val outputFile = summaryJson.get().asFile
        outputFile.parentFile.mkdirs()
        outputFile.writeText("{\"rows\": ${rawCsv.asFile.readLines().size}}")
    }
}

tasks.register("reportHtml") {
    dependsOn(summaryTask)
    inputs.file(summaryJson)
    outputs.file(reportHtml)
    doLast {
        val summary = summaryJson.get().asFile.readText()
        reportHtml.get().asFile.writeText("<html><body>$summary</body></html>")
    }
}
