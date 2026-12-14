final class Report {
    var computeCount = 0

    lazy var summary: String = {
        computeCount += 1
        return "total=42"
    }()
}

let report = Report()
let before = report.computeCount
let first = report.summary
let second = report.summary
print(before, first, second, report.computeCount)
