class Report {
    var computeCount = 0
        private set

    val summary: String by lazy {
        computeCount += 1
        "total=42"
    }
}

val report = Report()
println("before=${report.computeCount}")
val firstRead = report.summary
val secondRead = report.summary
println("first=$firstRead, second=$secondRead, count=${report.computeCount}")
