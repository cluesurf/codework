class Report {
    var computeCount = 0
        private set

    val summary: String by lazy {
        computeCount += 1
        "total=42"
    }
}

fun main() {
    val report = Report()
    println(report.computeCount)
    println(report.summary)
    println(report.summary)
    println(report.computeCount)
}
