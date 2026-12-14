var evaluatedCount = 0

func bumpCounter() -> String {
    evaluatedCount += 1
    return "hit \(evaluatedCount)"
}

func logIf(_ enabled: Bool, _ message: @autoclosure () -> String) -> String? {
    enabled ? message() : nil
}

let skipped = logIf(false, bumpCounter())
let afterSkip = evaluatedCount
let recorded = logIf(true, bumpCounter())
print(skipped ?? "skipped", afterSkip, recorded ?? "none", evaluatedCount)
